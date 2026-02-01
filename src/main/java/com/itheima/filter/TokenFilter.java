package com.itheima.filter;

import com.itheima.utils.BaseContext;
import com.itheima.utils.JwtUtils;
import io.jsonwebtoken.Claims;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;

import java.io.IOException;


@Slf4j
@WebFilter(urlPatterns = "/*")//拦截所有的请求
public class TokenFilter implements Filter {
    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {
        log.info("接收到登录请求，开始验证");
        HttpServletRequest request = (HttpServletRequest) servletRequest;
        HttpServletResponse response = (HttpServletResponse) servletResponse;
        String path = request.getServletPath();

        //获取请求路径
        if (path.contains("/login")) {
            //放行
            log.info("正在登录,放行");
            filterChain.doFilter(request, response);
        } else {
            //获取token
            String token = request.getHeader("token");
            //判断token是否为空
            if (token == null || token.isEmpty()) {
                //响应错误,401状态码
                log.info("令牌为空");
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            } else {
                //检测token是否正确
                try{
                    Claims claims = JwtUtils.parseToken(token);
                    Integer empId = (Integer) claims.get("id");
                    BaseContext.setCurrentId(empId);
                    log.info("令牌正确");
                    //放行
                    filterChain.doFilter(request,response);
                }catch(Exception e){
                    //响应错误,401状态码
                    log.info("令牌错误");
                    response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);

                }finally{//清空线程变量
                    BaseContext.removeCurrentId();
                }


            }
        }
    }
}

