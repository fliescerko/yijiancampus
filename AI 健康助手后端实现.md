# AI 健康助手实现文档

## 📋 架构说明

### 整体流程
```
前端（Android）
  ↓ 用户输入症状
  ↓ 发送 HTTP 请求
后端 API（Spring Boot）
  ↓ 接收请求
  ↓ 转发请求
大模型 API（DeepSeek/通义千问）
  ↓ 返回分析结果
后端 API
  ↓ 返回 JSON 响应
前端展示 + 推荐挂号科室
```

---

## 🎯 已实现的功能

### ✅ 后端（Spring Boot）

#### 1. **DTO 类**

**[`AiHealthRequest.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/dto/AiHealthRequest.java)** - AI 请求 DTO
```java
public class AiHealthRequest {
    private String message;           // 用户消息
    private List<ChatMessage> history; // 历史消息
    private Integer userId;           // 用户 ID
}
```

**[`AiHealthResponse.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/dto/AiHealthResponse.java)** - AI 响应 DTO
```java
public class AiHealthResponse {
    private String content;                // AI 回复内容
    private String recommendedDepartment;  // 推荐科室
    private boolean success;               // 是否成功
    private String error;                  // 错误信息
}
```

#### 2. **服务类**

**[`AiHealthService.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/service/AiHealthService.java)** - AI 健康服务
- ✅ 调用大模型 API（DeepSeek）
- ✅ 同步和异步调用支持
- ✅ 系统提示词配置
- ✅ 请求体构建
- ✅ 响应解析

**关键代码**：
```java
@Service
public class AiHealthService {
    private static final String API_URL = "https://api.deepseek.com/v1/chat/completions";
    private static final String API_KEY = "sk-your-api-key-here"; // TODO: 替换为你的 API Key
    
    public AiHealthResponse chat(AiHealthRequest request) {
        // 构建请求体
        JsonObject requestBody = buildRequestBody(request);
        
        // 发送 HTTP 请求
        HttpRequest httpRequest = HttpRequest.newBuilder()
                .uri(URI.create(API_URL))
                .header("Authorization", "Bearer " + API_KEY)
                .POST(HttpRequest.BodyPublishers.ofString(requestBody.toString()))
                .build();
        
        // 获取响应
        HttpResponse<String> response = httpClient.send(httpRequest, ...);
        
        // 解析并返回
        String content = parseResponseContent(response.body());
        return AiHealthResponse.success(content);
    }
}
```

#### 3. **控制器**

**[`AiHealthController.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/controller/AiHealthController.java)** - AI 健康控制器
- ✅ 同步聊天接口 `/api/ai-health/chat`
- ✅ 异步聊天接口 `/api/ai-health/chat/async`
- ✅ 健康检查接口 `/api/ai-health/status`

**API 接口**：
```java
@RestController
@RequestMapping("/api/ai-health")
public class AiHealthController {
    
    @Autowired
    private AiHealthService aiHealthService;
    
    @PostMapping("/chat")
    public ResponseEntity<AiHealthResponse> chat(@RequestBody AiHealthRequest request) {
        AiHealthResponse response = aiHealthService.chat(request);
        return response.isSuccess() ? ResponseEntity.ok(response) 
                                    : ResponseEntity.internalServerError().body(response);
    }
    
    @PostMapping("/chat/async")
    public DeferredResult<ResponseEntity<AiHealthResponse>> chatAsync(...) {
        // 异步调用，适合长时间等待
    }
    
    @GetMapping("/status")
    public ResponseEntity<String> status() {
        return ResponseEntity.ok("AI 健康助手服务运行中");
    }
}
```

---

### ✅ 前端（Android）

#### 1. **DTO 类**

**[`AiHealthRequest.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-APP/app/src/main/java/com/example/schoolhospitalsystem_app/AiHealthRequest.java)** - 前端请求 DTO

**[`AiHealthResponse.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-APP/app/src/main/java/com/example/schoolhospitalsystem_app/AiHealthResponse.java)** - 前端响应 DTO

#### 2. **API 接口**

**[`ApiService.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-APP/app/src/main/java/com/example/schoolhospitalsystem_app/ApiService.java)** - 添加了 AI 接口
```java
public interface ApiService {
    // AI 健康助手接口
    @POST("api/ai-health/chat")
    Call<AiHealthResponse> chatWithAI(@Body AiHealthRequest request);
    
    @GET("api/ai-health/status")
    Call<String> getAiHealthStatus();
}
```

---

## 🚀 使用方法

### 1️⃣ **配置后端 API Key**

修改 [`AiHealthService.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/service/AiHealthService.java#L33-L34)：
```java
private static final String API_KEY = "sk-your-api-key-here"; // 替换为你的 DeepSeek API Key
```

**支持的 AI 平台**：
- DeepSeek（默认）
- 通义千问
- 文心一言
- 其他兼容 OpenAI 格式的 API

---

### 2️⃣ **启动后端服务**

```bash
cd SchoolHospitalSystem-BACKEND
mvn spring-boot:run
```

后端会启动在 `http://localhost:8080`

---

### 3️⃣ **测试 API**

使用 Postman 或 curl 测试：

```bash
curl -X POST http://localhost:8080/api/ai-health/chat \
  -H "Content-Type: application/json" \
  -d '{
    "message": "我头疼发烧，应该挂什么科？"
  }'
```

**预期响应**：
```json
{
  "content": "根据您的症状，头疼发烧可能是感冒引起的...\n\n**推荐科室：发热门诊或呼吸内科**",
  "recommendedDepartment": "呼吸内科",
  "success": true
}
```

---

### 4️⃣ **前端调用示例**

在 Android Activity 中调用：

```java
// 创建请求
AiHealthRequest request = new AiHealthRequest("我头疼发烧，应该挂什么科？");

// 调用 API
ApiService apiService = RetrofitClient.getApiService();
Call<AiHealthResponse> call = apiService.chatWithAI(request);

call.enqueue(new Callback<AiHealthResponse>() {
    @Override
    public void onResponse(Call<AiHealthResponse> call, Response<AiHealthResponse> response) {
        if (response.isSuccessful() && response.body() != null) {
            AiHealthResponse aiResponse = response.body();
            
            // 显示 AI 回复
            String aiContent = aiResponse.getContent();
            String department = aiResponse.getRecommendedDepartment();
            
            tvAiResponse.setText(aiContent);
            tvDepartment.setText("推荐科室：" + department);
        }
    }
    
    @Override
    public void onFailure(Call<AiHealthResponse> call, Throwable t) {
        Toast.makeText(context, "AI 请求失败：" + t.getMessage(), Toast.LENGTH_SHORT).show();
    }
});
```

---

## 📊 系统提示词配置

后端服务中已配置系统提示词，限定 AI 角色：

```java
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
```

---

## 🔧 切换 AI 平台

### 使用通义千问

修改 [`AiHealthService.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/service/AiHealthService.java)：

```java
// 通义千问 API
private static final String API_URL = "https://dashscope.aliyuncs.com/api/v1/services/aigc/text-generation/generation";
private static final String API_KEY = "sk-your-dashscope-key";
private static final String MODEL = "qwen-turbo";
```

### 使用文心一言

```java
// 文心一言 API
private static final String API_URL = "https://aip.baidubce.com/rpc/2.0/ai_custom/v1/wenxinworkshop/chat/completions";
private static final String API_KEY = "your-baidu-key";
private static final String MODEL = "ernie-bot";
```

---

## 📝 请求示例

### 症状分析
```json
{
  "message": "我最近总是头晕，有时候还会恶心，是怎么回事？"
}
```

### 推荐科室
```json
{
  "message": "我想做个全面的体检，应该挂什么科？"
}
```

### 用药咨询
```json
{
  "message": "阿莫西林和头孢可以同时吃吗？"
}
```

### 报告解读
```json
{
  "message": "我的血常规检查显示白细胞偏高，是什么意思？"
}
```

---

## ⚠️ 注意事项

### 1. **API Key 安全**
- ✅ API Key 保存在后端，前端无法访问
- ✅ 不要将 API Key 提交到版本控制
- ✅ 建议使用环境变量或配置文件

### 2. **配置方式**

**方式 1：application.properties**
```properties
ai.deepseek.api-key=sk-your-api-key
ai.deepseek.url=https://api.deepseek.com/v1/chat/completions
```

**方式 2：环境变量**
```bash
export DEEPSEEK_API_KEY=sk-your-api-key
```

**方式 3：@Value 注入**
```java
@Value("${ai.deepseek.api-key}")
private String apiKey;
```

### 3. **超时设置**
```java
.connectTimeout(Duration.ofSeconds(30))  // 连接超时 30 秒
.readTimeout(Duration.ofSeconds(60))     // 读取超时 60 秒
```

### 4. **错误处理**
```java
if (response.statusCode() == 200) {
    return AiHealthResponse.success(content);
} else {
    return AiHealthResponse.error("AI 服务响应失败：" + response.statusCode());
}
```

---

## 🎨 前端 UI 实现参考

参考文档：[`AI 健康助手完整实现.md`](file:///d:/SchoolHospitalSystem/AI 健康助手完整实现.md)

### 需要的布局文件
- `activity_ai_assistant.xml` - 主界面
- `item_message_user.xml` - 用户消息气泡
- `item_message_ai.xml` - AI 消息气泡

### 需要的资源
- `ic_ai.png` - AI 头像图标
- `ic_avatar.png` - 用户头像图标
- `bg_message_user.xml` - 用户消息背景
- `bg_message_ai.xml` - AI 消息背景
- `bg_send_button.xml` - 发送按钮背景

---

## 📈 性能优化

### 1. **使用异步调用**
```java
@PostMapping("/chat/async")
public DeferredResult<ResponseEntity<AiHealthResponse>> chatAsync(...) {
    // 不阻塞主线程，提升用户体验
}
```

### 2. **消息历史缓存**
```java
// 只保留最近 10 条消息
int start = Math.max(0, history.size() - 10);
```

### 3. **连接池**
```java
HttpClient httpClient = HttpClient.newBuilder()
    .connectTimeout(Duration.ofSeconds(30))
    .build();
```

---

## ✅ 完成检查清单

- [x] 创建后端 DTO（AiHealthRequest、AiHealthResponse）
- [x] 创建后端服务（AiHealthService）
- [x] 创建后端控制器（AiHealthController）
- [x] 创建前端 DTO（AiHealthRequest、AiHealthResponse）
- [x] 更新 ApiService 接口
- [x] 配置 API Key
- [ ] 测试 API 接口
- [ ] 集成到 AI Activity
- [ ] 测试完整流程

---

## 🎯 下一步

1. **获取 DeepSeek API Key**
   - 访问 https://platform.deepseek.com/
   - 注册账号
   - 创建 API Key

2. **配置 API Key**
   ```java
   private static final String API_KEY = "sk-your-actual-api-key";
   ```

3. **启动后端测试**
   ```bash
   mvn spring-boot:run
   ```

4. **测试 API 接口**
   ```bash
   curl -X POST http://localhost:8080/api/ai-health/chat \
     -H "Content-Type: application/json" \
     -d '{"message": "我头疼，应该挂什么科？"}'
   ```

5. **集成到 Android 应用**
   - 使用现有的 AI Activity 布局
   - 调用后端 API
   - 显示 AI 回复

---

## 📚 相关文件

### 后端文件
- [`AiHealthRequest.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/dto/AiHealthRequest.java)
- [`AiHealthResponse.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/dto/AiHealthResponse.java)
- [`AiHealthService.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/service/AiHealthService.java)
- [`AiHealthController.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-BACKEND/src/main/java/com/example/schoolhospitalsystem/controller/AiHealthController.java)

### 前端文件
- [`AiHealthRequest.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-APP/app/src/main/java/com/example/schoolhospitalsystem_app/AiHealthRequest.java)
- [`AiHealthResponse.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-APP/app/src/main/java/com/example/schoolhospitalsystem_app/AiHealthResponse.java)
- [`ApiService.java`](file:///d:/SchoolHospitalSystem/SchoolHospitalSystem-APP/app/src/main/java/com/example/schoolhospitalsystem_app/ApiService.java)

---

## 🎉 总结

现在你已经完成了 AI 健康助手的后端架构！

**核心优势**：
- ✅ API Key 安全存储在后端
- ✅ 前端不直接调用大模型 API
- ✅ 后端统一管理 AI 服务
- ✅ 支持多种 AI 平台切换
- ✅ 完整的错误处理
- ✅ 同步和异步调用支持

**架构流程**：
```
用户 → Android App → 后端 API → 大模型 API → 后端 → Android 展示
```

接下来只需要：
1. 配置你的 DeepSeek API Key
2. 启动后端服务
3. 测试 API
4. 集成到 Android 界面

就完成了！🚀
