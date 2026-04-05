package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.dto.AiHealthRequest;
import com.example.schoolhospitalsystem.dto.AiHealthResponse;
import com.example.schoolhospitalsystem.service.AiHealthService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.context.request.async.DeferredResult;

/**
 * AI 健康助手控制器
 * 提供 AI 健康咨询接口
 */
@RestController
@RequestMapping("/api/ai-health")
@CrossOrigin(origins = "*") // 允许跨域
public class AiHealthController {
    
    private static final Logger log = LoggerFactory.getLogger(AiHealthController.class);
    
    @Autowired
    private AiHealthService aiHealthService;
    
    /**
     * AI 健康咨询接口（同步）
     * @param request AI 请求
     * @return AI 响应
     */
    @PostMapping("/chat")
    public ResponseEntity<AiHealthResponse> chat(@RequestBody AiHealthRequest request) {
        log.info("收到 AI 健康咨询请求");
        
        // 验证请求
        if (request.getMessage() == null || request.getMessage().trim().isEmpty()) {
            return ResponseEntity.badRequest()
                    .body(AiHealthResponse.error("消息内容不能为空"));
        }
        
        // 调用 AI 服务
        AiHealthResponse response = aiHealthService.chat(request);
        
        if (response.isSuccess()) {
            return ResponseEntity.ok(response);
        } else {
            return ResponseEntity.internalServerError().body(response);
        }
    }
    
    /**
     * AI 健康咨询接口（异步）
     * @param request AI 请求
     * @return 异步结果
     */
    @PostMapping("/chat/async")
    public DeferredResult<ResponseEntity<AiHealthResponse>> chatAsync(@RequestBody AiHealthRequest request) {
        log.info("收到 AI 健康咨询异步请求");
        
        // 创建异步结果（超时时间 60 秒）
        DeferredResult<ResponseEntity<AiHealthResponse>> deferredResult = 
                new DeferredResult<>(60000L);
        
        // 验证请求
        if (request.getMessage() == null || request.getMessage().trim().isEmpty()) {
            deferredResult.setResult(ResponseEntity.badRequest()
                    .body(AiHealthResponse.error("消息内容不能为空")));
            return deferredResult;
        }
        
        // 异步调用 AI 服务
        aiHealthService.chatAsync(request, new AiHealthService.AiCallback() {
            @Override
            public void onComplete(AiHealthResponse response) {
                if (response.isSuccess()) {
                    deferredResult.setResult(ResponseEntity.ok(response));
                } else {
                    deferredResult.setResult(ResponseEntity.internalServerError().body(response));
                }
            }
            
            @Override
            public void onError(String error) {
                log.error("AI 异步请求错误：{}", error);
                deferredResult.setResult(ResponseEntity.internalServerError()
                        .body(AiHealthResponse.error(error)));
            }
        });
        
        return deferredResult;
    }
    
    /**
     * 健康检查接口
     * @return 服务状态
     */
    @GetMapping("/status")
    public ResponseEntity<String> status() {
        return ResponseEntity.ok("AI 健康助手服务运行中");
    }
}
