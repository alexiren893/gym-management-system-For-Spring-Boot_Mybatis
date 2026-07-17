package com.gym.security;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import java.nio.charset.StandardCharsets;
import java.util.HashMap;

@Component
public class SessionAuthInterceptor  implements HandlerInterceptor {

    private final ObjectMapper objectMapper;

    public SessionAuthInterceptor(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    private Boolean isPublicApi(String uri){
        return uri == null
                || uri.startsWith("/api")
                || uri.startsWith("/api/adminLogin")
                || uri.startsWith("/api/userLogin")
                || uri.startsWith("/api/logout");
    }

    private Boolean isUserApi(String uri){
        return uri != null && (
                uri.equals("/api/toUserMain")
                || uri.startsWith("/api/user/")
                || uri.startsWith("/api/chat/")
                );
    }

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {

        //----------------------编写放行业务----------------------
        if ("OPTIONS".equalsIgnoreCase(request.getMethod())) {
            return true;
        }

        String uri = request.getRequestURI();
        if (uri != null && !uri.startsWith("/api")){
            return true;
        }

        Boolean requireUser = isUserApi(uri);
        String requireSessionRole =requireUser ? "user" : "admin";

        //使用之前登录的会话session，false表示不创建新的会话
        HttpSession session = request.getSession(false);
        //如果session存在，同时登录的是用户或admin，放行该请求
        if (session != null && session.getAttribute(requireSessionRole) != null){
            return true;
        }

        //---------------------编写不放行业务----------------------
        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        response.setCharacterEncoding(StandardCharsets.UTF_8.name());
        response.setContentType(MediaType.APPLICATION_JSON_VALUE);

        HashMap<String, Object> resp = new HashMap<>();
        resp.put("success",false);
        resp.put("message","未登录");
        response.getWriter().write(objectMapper.writeValueAsString(resp));

        return HandlerInterceptor.super.preHandle(request, response, handler);
    }
}
