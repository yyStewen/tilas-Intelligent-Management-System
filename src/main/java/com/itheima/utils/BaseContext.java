package com.itheima.utils;

public class BaseContext {
    // 创建一个 ThreadLocal 变量
    private static ThreadLocal<Integer> threadLocal = new ThreadLocal<>();

    // 存入当前登录用户ID
    public static void setCurrentId(Integer id) {
        threadLocal.set(id);
    }

    // 获取当前登录用户ID
    public static Integer getCurrentId() {
        return threadLocal.get();
    }

    // 移除当前用户ID（防止内存泄漏）
    public static void removeCurrentId() {
        threadLocal.remove();
    }
}