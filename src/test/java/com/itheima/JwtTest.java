package com.itheima;


import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import org.junit.jupiter.api.Test;

import java.util.Date;
import java.util.HashMap;
import java.util.Map;


public class JwtTest {

    private static final Map<String, Object> dataMap = new HashMap<>();
    static {
        dataMap.put("id", 1);
        dataMap.put("username", "admin");
    }
    @ Test
    public void testGenerateJwt(){
        String jwt=Jwts.builder().signWith(SignatureAlgorithm.HS256, "aXRoZWltYQ==").
                addClaims(dataMap).
                setExpiration(new Date(System.currentTimeMillis() + 60 * 60 * 1000)).compact();
        System.out.println(jwt);
    }
}
