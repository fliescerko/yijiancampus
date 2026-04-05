package com.example.schoolhospitalsystem.dto;

/**
 * AI 健康助手响应 DTO
 */
public class AiHealthResponse {
    
    /**
     * AI 回复内容
     */
    private String content;
    
    /**
     * 推荐的科室（可选）
     */
    private String recommendedDepartment;
    
    /**
     * 是否成功
     */
    private boolean success;
    
    /**
     * 错误信息（如果失败）
     */
    private String error;
    
    public AiHealthResponse() {
    }
    
    public AiHealthResponse(String content, boolean success) {
        this.content = content;
        this.success = success;
    }
    
    public static AiHealthResponse success(String content) {
        return new AiHealthResponse(content, true);
    }
    
    public static AiHealthResponse error(String error) {
        AiHealthResponse response = new AiHealthResponse();
        response.success = false;
        response.error = error;
        return response;
    }
    
    public String getContent() {
        return content;
    }
    
    public void setContent(String content) {
        this.content = content;
    }
    
    public String getRecommendedDepartment() {
        return recommendedDepartment;
    }
    
    public void setRecommendedDepartment(String recommendedDepartment) {
        this.recommendedDepartment = recommendedDepartment;
    }
    
    public boolean isSuccess() {
        return success;
    }
    
    public void setSuccess(boolean success) {
        this.success = success;
    }
    
    public String getError() {
        return error;
    }
    
    public void setError(String error) {
        this.error = error;
    }
}
