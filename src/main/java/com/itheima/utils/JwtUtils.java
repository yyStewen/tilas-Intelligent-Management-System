package com.itheima.utils;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import java.util.Date;
import java.util.Map;

public class JwtUtils {

    // 建议从配置文件读取，密钥长度需满足算法要求
    private static final String SECRET_KEY = "aXRoZWltYQ==";
    // 默认过期时间：1小时 (毫秒)
    private static final long EXPIRE_TIME = 60 * 60 * 1000;

    /**
     * 生成 JWT 令牌
     */
    public static String generateToken(Map<String, Object> claims) {
        return Jwts.builder()
                .setClaims(claims) // 设置自定义载荷
                .setIssuedAt(new Date()) // 设置签发时间
                .setExpiration(new Date(System.currentTimeMillis() + EXPIRE_TIME)) // 设置过期时间
                .signWith(SignatureAlgorithm.HS256, SECRET_KEY) // 签名算法及密钥
                .compact();
    }

    /**
     * 解析 JWT 令牌
     * @return Claims 包含令牌中存储的数据
     */
    public static Claims parseToken(String token) throws Exception{
        return Jwts.parser()
                .setSigningKey(SECRET_KEY)
                .parseClaimsJws(token)
                .getBody();
    }
}
