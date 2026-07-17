package com.gym.service.impl;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.gym.service.ChatService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;

@Service
public class ChatServiceImpl implements ChatService {
    @Value("${deepseek.api.key}")
    private  String apiKeyFromConfig;

    @Value("${deepseek.api.url::https://api.deepsseek.com/v1/chat/completions}")
    private String apiUrl;

    @Value("${deepseek.api.model}")
    private String defaultModel;


    @Override
    public String queryChat(String content, String model) {
        //判断空值
        String messageIsExist = content == null || content.trim().isEmpty() ? "您还没有输入问题哦。" : content.trim();
        String modelIsExist = model == null || model.trim().isEmpty() ? defaultModel : model.trim();
        String apiKey = apiKeyFromConfig;
        if (apiKey == null || apiKey.trim().isEmpty()) {
            apiKey = System.getenv("DEEPSEEK_API_KEY");
        }
        if (apiKey == null || apiKey.trim().isEmpty()) {
            return "apiKey is empty";
        }
        if (apiUrl == null || apiUrl.trim().isEmpty()) {
            throw  new RuntimeException("apiUrl is empty");
        }

        //整合会话包并请求
        try
        {
            //创建JSON解析器ObjectMapper，Java对象与JSON数据之间的双向转换，用于处理请求体和响应体
            ObjectMapper objectMapper = new ObjectMapper();
            HashMap<String, Object> payload = new HashMap<>();
            payload.put("model", modelIsExist);
            payload.put("stream", false);

            //创建动态数组，用于存储会话消息
            ArrayList<HashMap<String, String>> messageList = new ArrayList<>();
            messageList.add(new HashMap<>() {{
                put("role", "system");
                put("content", "你是一个健身房训练与饮食建议助手。回答要具体、可执行，并给出需要的注意事项。"+
                        "如果用户消息中包含“系统补充信息”里列出的会员课程，请先用简短的中文总结出“该会员报名了哪些课程”，"+
                        "然后再结合这些课程安排来回答用户的后续问题。");
            }});

            messageList.add(new HashMap<>() {{
                put("role", "user");
                put("content", messageIsExist);
            }});

            //整合会话包并请求结果
            payload.put("messages", messageList);

            //将payload的HashMap对象转换为JSON字符串，作为请求体
            String requestBody = objectMapper.writeValueAsString(payload);
            HttpURLConnection urlConnection =(HttpURLConnection) new URL(apiUrl).openConnection();
            urlConnection.setRequestMethod("POST");
            urlConnection.setDoOutput(true);
            //设置请求头
            urlConnection.setRequestProperty("Authorization", "Bearer " + apiKey);
            urlConnection.setRequestProperty("Content-Type", "application/json;charset=UTF-8");

            OutputStream os = urlConnection.getOutputStream();
            os.write(requestBody.getBytes(StandardCharsets.UTF_8));
            //刷新输出流，确保数据被写入网络连接
            os.flush();
            os.close();

            //获取响应状态码
            int statusCode = urlConnection.getResponseCode();
            //根据状态码判断是否成功
            InputStream is = statusCode >= 200 && statusCode < 300 ? urlConnection.getInputStream() : urlConnection.getErrorStream();
            //读取响应体
            String responseBody = readAll(is);
            if (statusCode <200 || statusCode >= 300) {
                throw new RuntimeException("DEEPSEEK API error: " + responseBody);
            }

            JsonNode root = objectMapper.readTree(responseBody);
            JsonNode choices = root.path("choices");
            if (choices.isArray() && !choices.isEmpty()) {
                JsonNode message = choices.get(0).path("message");
                String reply = message.path("content").asText(null);
                if (reply != null && !reply.isEmpty()) {
                    return reply;
                }
            }
            throw new RuntimeException("DEEPSEEK 返回的choices[0].message.content为空");



        } catch (IOException e) {
            throw new RuntimeException("DEEPSEEK 调用失败");
        }

    }

    private String readAll(InputStream is) throws IOException {
        if (is == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        BufferedReader br = new BufferedReader((new InputStreamReader(is, StandardCharsets.UTF_8)));
        String line;
        while ((line = br.readLine()) != null) {
            sb.append(line);
        }
        br.close();
        return sb.toString();
    }
}
