package com.gym.config;

import com.gym.security.SessionAuthInterceptor;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    private final SessionAuthInterceptor sessionAuthInterceptor;
    public WebMvcConfig(SessionAuthInterceptor sessionAuthInterceptor) {
        this.sessionAuthInterceptor = sessionAuthInterceptor;
    }

    //Spring Boot中配置CORS跨域资源共享的设置，CorsRegistry是CORS配置的注册中心。
    // 用于配置后端服务器允许哪些前端地址跨域访问它的接口。
    @Override
    public void addCorsMappings(CorsRegistry registry) {
        //对所有后端接口路径（ /** 表示匹配所有 URL）启用 CORS 规则
        registry.addMapping("/**")
                //允许来自 http://localhost:5173访问
                .allowedOrigins("http://localhost:5173")
                .allowedMethods("GET","POST","PUT","DELETE","OPTIONS","PATCH")
                //允许请求携带 任意 自定义请求头（ * 表示不限制）。
                .allowedHeaders("*")
                .allowCredentials(true);
    }

    // 配置拦截器
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        //添加拦截方法
        registry.addInterceptor(sessionAuthInterceptor)
                //配置需要拦截的地址
                .addPathPatterns("/api/**")
                //配置不需要拦截的地址
                .excludePathPatterns(
                        "/api/adminLogin",
                        "/api/userLogin",
                        "/api/logout"
                );
    }
}
