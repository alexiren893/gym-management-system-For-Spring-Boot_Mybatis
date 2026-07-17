package com.gym.controller;

import com.gym.pojo.ClassOrder;
import com.gym.pojo.Member;
import com.gym.service.ChatService;
import com.gym.service.ClassOrderService;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/chat")
public class ApiChatController {
    private ChatService chatService;

    private ClassOrderService classOrderService;

    public ApiChatController(ChatService chatService, ClassOrderService classOrderService) {
        this.chatService = chatService;
        this.classOrderService = classOrderService;
    }

    @PostMapping("/query")
    public Map<String,Object> query(
            @RequestParam("content") String content,
            @RequestParam("model") String model,
            HttpSession session) {

        HashMap<String, Object> resp = new HashMap<>();
        try {
            Member member =(Member)session.getAttribute("member");
            String enhancedContent = builderContentWithMemberClassOrder(content, member);

            String reply = chatService.queryChat(enhancedContent, model);
            resp.put("success", true);
            resp.put("reply", reply);

        } catch (Exception e) {
            resp.put("success", false);
            resp.put("reply", e.getMessage());

    }
        return resp;
}

 private String builderContentWithMemberClassOrder(String RowContent,Member member){
        if (member == null|| member.getMemberAccount() == null) {
            return RowContent;
        }
        List<ClassOrder> classOrders = classOrderService.listByMemberAccount(member.getMemberAccount());
        if ( classOrders == null || classOrders.isEmpty()) {
            return RowContent;
        }

        //获取会员已报名课程信息列表后流处理，将课程信息转换为字符串格式
     String classOrderInfo = classOrders.stream().
             map(order -> String.format("课程名称：%s，教练：%s，上课时间：%s",
                     order.getClassName(), order.getCoach(), order.getClassBegin()))
             .collect(Collectors.joining(";"));

        String memberInfo = String.format("会员：%s，已报名课程：%s", member.getMemberName(), classOrderInfo);
     StringBuilder sb = new StringBuilder();
     sb.append(RowContent == null ? "" : RowContent.trim());
     sb.append("\n\n");
     sb.append("[系统补充信息]下面是该会员当前已经报名的课程信息，请先根据这些信息，明确地告诉用户‘我报名了哪些课程’，再结合课程回答问题：\n");
     sb.append(memberInfo);
     sb.append("\n");
     sb.append(classOrderInfo);

     return sb.toString();
 }
}
