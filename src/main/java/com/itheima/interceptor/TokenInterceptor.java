package com.itheima.interceptor;


import com.itheima.utils.JwtUtils;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

//拦截器类的实现
@Slf4j
@Component
public class TokenInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        log.info("接收到登录请求，开始验证");

        String path = request.getRequestURL().toString();

        //获取请求路径
        if (path.contains("/login")) {
            //放行
            log.info("正在登录,放行");
            return true;
        } else {
            //获取token
            String token = request.getHeader("token");
            //判断token是否为空
            if (token == null || token.isEmpty()) {
                //响应错误,401状态码
                log.info("令牌为空");
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                return false;
            } else {
                //检测token是否正确
                try{
                    JwtUtils.parseToken(token);
                }catch(Exception e){
                    //响应错误,401状态码
                    log.info("令牌错误");
                    response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                    return false;
                }
                //token正确，放行
                log.info("令牌正确");
                return true;
            }
        }
    }
}
