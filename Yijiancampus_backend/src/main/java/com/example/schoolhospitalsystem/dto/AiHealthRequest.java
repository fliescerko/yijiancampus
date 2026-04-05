package com.example.schoolhospitalsystem.dto;

import java.util.List;

/**
 * AI 健康助手请求 DTO
 */
public class AiHealthRequest {
    
    /**
     * 用户消息内容
     */
    private String message;
    
    /**
     * 历史消息记录（可选）
     */
    private List<ChatMessage> history;
    
    /**
     * 用户 ID（可选，用于记录）
     */
    private Integer userId;
    
    public AiHealthRequest() {
    }
    
    public AiHealthRequest(String message) {
        this.message = message;
    }
    
    public String getMessage() {
        return message;
    }
    
    public void setMessage(String message) {
        this.message = message;
    }
    
    public List<ChatMessage> getHistory() {
        return history;
    }
    
    public void setHistory(List<ChatMessage> history) {
        this.history = history;
    }
    
    public Integer getUserId() {
        return userId;
    }
    
    public void setUserId(Integer userId) {
        this.userId = userId;
    }
    
    /**
     * 聊天消息内部类
     */
    public static class ChatMessage {
        private String role; // "user" or "assistant"
        private String content;
        
        public ChatMessage() {
        }
        
        public ChatMessage(String role, String content) {
            this.role = role;
            this.content = content;
        }
        
        public String getRole() {
            return role;
        }
        
        public void setRole(String role) {
            this.role = role;
        }
        
        public String getContent() {
            return content;
        }
        
        public void setContent(String content) {
            this.content = content;
        }
    }
}
