package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.dto.AiHealthRequest;
import com.example.schoolhospitalsystem.dto.AiHealthResponse;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.List;
import java.util.concurrent.CompletableFuture;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import com.google.gson.JsonArray;
import com.google.gson.JsonParser;

/**
 * AI 健康助手服务类
 * 负责调用大模型 API（DeepSeek/通义千问等）
 */
@Service
public class AiHealthService {
    
    private static final Logger log = LoggerFactory.getLogger(AiHealthService.class);
    
    // AI API 配置（可以配置在 application.properties 中）
    private static final String API_URL = "https://api.deepseek.com/v1/chat/completions";
    private static final String API_KEY = "sk-9b2215fefbfd40cbb83258e5db382a4c";
    private static final String MODEL = "deepseek-chat";
    
    // 系统提示词
    private static final String SYSTEM_PROMPT = 
        "你是一位专业的医院 AI 健康助手，名叫「健康小助手」。" +
        "你的职责是：\n" +
        "1. 根据用户描述的症状，分析可能的原因\n" +
        "2. 推荐用户应该挂哪个科室\n" +
        "3. 提供基础健康建议\n" +
        "4. 解读化验报告中的指标\n" +
        "5. 提供用药注意事项\n\n" +
        "注意：\n" +
        "- 回答简洁清晰，使用通俗语言\n" +
        "- 对于严重症状，建议立即就医\n" +
        "- 不能替代医生诊断，仅供参考\n" +
        "- 回答用中文\n" +
        "- 在回答的最后，明确推荐应该挂哪个科室";
    
    private final HttpClient httpClient;
    private final Gson gson;
    
    public AiHealthService() {
        this.httpClient = HttpClient.newBuilder()
                .connectTimeout(Duration.ofSeconds(30))
                .build();
        this.gson = new Gson();
    }
    
    /**
     * 发送消息到 AI 并获取回复
     * @param request AI 请求
     * @return AI 响应
     */
    public AiHealthResponse chat(AiHealthRequest request) {
        try {
            log.info("收到 AI 健康咨询请求，用户消息：{}", request.getMessage());
            
            // 构建请求体
            JsonObject requestBody = buildRequestBody(request);
            
            // 发送 HTTP 请求
            HttpRequest httpRequest = HttpRequest.newBuilder()
                    .uri(URI.create(API_URL))
                    .timeout(Duration.ofSeconds(60))
                    .header("Content-Type", "application/json")
                    .header("Authorization", "Bearer " + API_KEY)
                    .POST(HttpRequest.BodyPublishers.ofString(requestBody.toString()))
                    .build();
            
            // 同步发送请求
            HttpResponse<String> response = httpClient.send(httpRequest, 
                    HttpResponse.BodyHandlers.ofString());
            
            // 解析响应
            if (response.statusCode() == 200) {
                String content = parseResponseContent(response.body());
                log.info("AI 回复：{}", content);
                return AiHealthResponse.success(content);
            } else {
                log.error("AI API 请求失败，状态码：{}", response.statusCode());
                log.error("响应内容：{}", response.body());
                return AiHealthResponse.error("AI 服务响应失败：" + response.statusCode());
            }
            
        } catch (IOException e) {
            log.error("AI API 网络错误", e);
            return AiHealthResponse.error("网络连接失败：" + e.getMessage());
        } catch (InterruptedException e) {
            log.error("AI API 请求被中断", e);
            Thread.currentThread().interrupt();
            return AiHealthResponse.error("请求被中断");
        } catch (Exception e) {
            log.error("AI API 未知错误", e);
            return AiHealthResponse.error("服务异常：" + e.getMessage());
        }
    }
    
    /**
     * 异步发送消息到 AI
     * @param request AI 请求
     * @param callback 回调接口
     */
    public void chatAsync(AiHealthRequest request, AiCallback callback) {
        CompletableFuture.supplyAsync(() -> chat(request))
                .thenAccept(callback::onComplete)
                .exceptionally(ex -> {
                    callback.onError(ex.getMessage());
                    return null;
                });
    }
    
    /**
     * 构建请求体
     */
    private JsonObject buildRequestBody(AiHealthRequest request) {
        JsonObject root = new JsonObject();
        root.addProperty("model", MODEL);
        root.addProperty("temperature", 0.7);
        root.addProperty("max_tokens", 1000);
        
        JsonArray messages = new JsonArray();
        
        // 系统消息
        JsonObject systemMsg = new JsonObject();
        systemMsg.addProperty("role", "system");
        systemMsg.addProperty("content", SYSTEM_PROMPT);
        messages.add(systemMsg);
        
        // 历史消息（如果有）
        if (request.getHistory() != null && !request.getHistory().isEmpty()) {
            for (AiHealthRequest.ChatMessage msg : request.getHistory()) {
                JsonObject historyMsg = new JsonObject();
                historyMsg.addProperty("role", msg.getRole());
                historyMsg.addProperty("content", msg.getContent());
                messages.add(historyMsg);
            }
        }
        
        // 当前用户消息
        JsonObject userMsg = new JsonObject();
        userMsg.addProperty("role", "user");
        userMsg.addProperty("content", request.getMessage());
        messages.add(userMsg);
        
        root.add("messages", messages);
        return root;
    }
    
    /**
     * 解析 AI 响应内容
     */
    private String parseResponseContent(String responseBody) throws Exception {
        JsonObject json = JsonParser.parseString(responseBody).getAsJsonObject();
        
        if (json.has("choices")) {
            JsonArray choices = json.getAsJsonArray("choices");
            if (choices.size() > 0) {
                JsonObject firstChoice = choices.get(0).getAsJsonObject();
                if (firstChoice.has("message")) {
                    JsonObject message = firstChoice.getAsJsonObject("message");
                    if (message.has("content")) {
                        return message.get("content").getAsString();
                    }
                }
            }
        }
        
        throw new Exception("无法解析 AI 响应内容");
    }
    
    /**
     * AI 回调接口
     */
    public interface AiCallback {
        void onComplete(AiHealthResponse response);
        void onError(String error);
    }
}
