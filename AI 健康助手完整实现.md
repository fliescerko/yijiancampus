# AI 健康助手完整实现

## 第一步：添加依赖

```gradle
// app/build.gradle
dependencies {
    // 网络请求
    implementation 'com.squareup.okhttp3:okhttp:4.12.0'
    implementation 'com.squareup.okhttp3:logging-interceptor:4.12.0'
    // JSON解析
    implementation 'com.google.code.gson:gson:2.10.1'
    // 下拉刷新
    implementation 'androidx.swiperefreshlayout:swiperefreshlayout:1.1.0'
}
```

---

## 第二步：创建 AI Activity布局

`activity_ai_assistant.xml`

```xml
<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:background="@color/hospital_light_gray">

    <!--顶部标题栏 -->
    <LinearLayout
        android:id="@+id/toolbar"
        android:layout_width="0dp"
        android:layout_height="56dp"
        android:background="@color/hospital_blue"
        android:gravity="center_vertical"
        android:orientation="horizontal"
        android:paddingStart="8dp"
        android:paddingEnd="16dp"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent">

        <ImageButton
            android:id="@+id/btn_back"
            android:layout_width="40dp"
            android:layout_height="40dp"
            android:background="?attr/selectableItemBackgroundBorderless"
            android:src="@drawable/ic_back"
            android:tint="@color/hospital_white"
            android:contentDescription="返回"/>

        <ImageView
            android:layout_width="32dp"
            android:layout_height="32dp"
            android:src="@drawable/ic_ai"
            android:layout_marginStart="8dp"
            android:contentDescription="AI图标"/>

        <LinearLayout
            android:layout_width="0dp"
            android:layout_height="wrap_content"
            android:layout_weight="1"
            android:orientation="vertical"
            android:layout_marginStart="8dp">

            <TextView
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="AI 健康助手"
                android:textColor="@color/hospital_white"
                android:textSize="18sp"
                android:textStyle="bold"/>

            <TextView
                android:id="@+id/tv_status"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="● 在线"
                android:textColor="#90EE90"
                android:textSize="12sp"/>
        </LinearLayout>

        <ImageButton
            android:id="@+id/btn_clear"
            android:layout_width="40dp"
            android:layout_height="40dp"
            android:background="?attr/selectableItemBackgroundBorderless"
            android:src="@drawable/ic_delete"
            android:tint="@color/hospital_white"
            android:contentDescription="清空对话"/>
    </LinearLayout>

    <!-- 快捷功能区 -->
    <HorizontalScrollView
        android:id="@+id/scroll_quick"
        android:layout_width="0dp"
        android:layout_height="wrap_content"
        android:scrollbars="none"
        android:paddingStart="12dp"
        android:paddingEnd="12dp"
        android:paddingTop="8dp"
        android:paddingBottom="8dp"
        app:layout_constraintTop_toBottomOf="@id/toolbar"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintEnd_toEndOf="parent">

        <LinearLayout
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:orientation="horizontal">

            <com.google.android.material.chip.Chip
                android:id="@+id/chip_symptom"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="🤒 症状分析"
                android:layout_marginEnd="8dp"/>

            <com.google.android.material.chip.Chip
                android:id="@+id/chip_department"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="🏥 推荐科室"
                android:layout_marginEnd="8dp"/>

            <com.google.android.material.chip.Chip
                android:id="@+id/chip_medicine"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="💊 用药咨询"
                android:layout_marginEnd="8dp"/>

            <com.google.android.material.chip.Chip
                android:id="@+id/chip_health"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="❤️ 健康建议"
                android:layout_marginEnd="8dp"/>

            <com.google.android.material.chip.Chip
                android:id="@+id/chip_report"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="📋 报告解读"
                android:layout_marginEnd="8dp"/>
        </LinearLayout>
    </HorizontalScrollView>

    <!-- 聊天消息列表 -->
    <androidx.recyclerview.widget.RecyclerView
        android:id="@+id/rv_messages"
        android:layout_width="0dp"
        android:layout_height="0dp"
        android:paddingStart="12dp"
        android:paddingEnd="12dp"
        android:paddingTop="8dp"
        android:paddingBottom="8dp"
        android:clipToPadding="false"
        app:layout_constraintTop_toBottomOf="@id/scroll_quick"
        app:layout_constraintBottom_toTopOf="@id/layout_input"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintEnd_toEndOf="parent"/>

    <!-- 正在输入提示 -->
    <LinearLayout
        android:id="@+id/layout_typing"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:orientation="horizontal"
        android:gravity="center_vertical"
        android:background="@drawable/bg_message_ai"
        android:padding="12dp"
        android:layout_margin="12dp"
        android:visibility="gone"
        app:layout_constraintBottom_toTopOf="@id/layout_input"
        app:layout_constraintStart_toStartOf="parent">

        <TextView
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:text="AI 正在思考"
            android:textColor="@color/hospital_dark_blue"
            android:textSize="14sp"/><ProgressBar
            android:layout_width="20dp"
            android:layout_height="20dp"
            android:layout_marginStart="8dp"
            style="?android:attr/progressBarStyleSmall"/>
    </LinearLayout>

    <!-- 底部输入区-->
    <LinearLayout
        android:id="@+id/layout_input"
        android:layout_width="0dp"
        android:layout_height="wrap_content"
        android:orientation="horizontal"
        android:background="@color/hospital_white"
        android:padding="8dp"
        android:gravity="center_vertical"
        android:elevation="8dp"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintEnd_toEndOf="parent">

        <com.google.android.material.textfield.TextInputEditText
            android:id="@+id/et_input"
            android:layout_width="0dp"
            android:layout_height="wrap_content"
            android:layout_weight="1"
            android:hint="描述您的症状或健康问题..."
            android:textSize="14sp"
            android:maxLines="4"
            android:background="@drawable/bg_input"
            android:padding="12dp"
            android:imeOptions="actionSend"
            android:inputType="textMultiLine"/>

        <ImageButton
            android:id="@+id/btn_send"
            android:layout_width="48dp"
            android:layout_height="48dp"
            android:layout_marginStart="8dp"
            android:background="@drawable/bg_send_button"
            android:src="@drawable/ic_send"
            android:tint="@color/hospital_white"
            android:contentDescription="发送"/>
    </LinearLayout>

</androidx.constraintlayout.widget.ConstraintLayout>
```

---

## 第三步：消息列表Item布局

`item_message_user.xml`
```xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="wrap_content"
    android:orientation="horizontal"
    android:gravity="end"
    android:padding="4dp">

    <LinearLayout
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:orientation="vertical"
        android:layout_marginEnd="8dp"
        android:gravity="end">

        <TextView
            android:id="@+id/tv_time"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textSize="10sp"
            android:textColor="#999999"
            android:layout_marginBottom="4dp"/>

        <TextView
            android:id="@+id/tv_message"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:maxWidth="260dp"
            android:background="@drawable/bg_message_user"
            android:padding="12dp"
            android:textColor="@color/hospital_white"
            android:textSize="15sp"
            android:lineSpacingExtra="4dp"/>
    </LinearLayout>

    <ImageView
        android:layout_width="36dp"
        android:layout_height="36dp"
        android:src="@drawable/ic_avatar"
        android:contentDescription="用户头像"/>
</LinearLayout>
```

`item_message_ai.xml`
```xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="wrap_content"
    android:orientation="horizontal"
    android:gravity="start"
    android:padding="4dp">

    <ImageView
        android:layout_width="36dp"
        android:layout_height="36dp"
        android:src="@drawable/ic_ai"
        android:contentDescription="AI头像"/>

    <LinearLayout
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:orientation="vertical"
        android:layout_marginStart="8dp">

        <TextView
            android:id="@+id/tv_time"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textSize="10sp"
            android:textColor="#999999"
            android:layout_marginBottom="4dp"/>

        <TextView
            android:id="@+id/tv_message"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:maxWidth="260dp"
            android:background="@drawable/bg_message_ai"
            android:padding="12dp"
            android:textColor="@color/hospital_dark_blue"
            android:textSize="15sp"
            android:lineSpacingExtra="4dp"/>
    </LinearLayout>
</LinearLayout>
```

---

## 第四步：数据模型

`ChatMessage.java`
```java
public class ChatMessage {
    public static final int TYPE_USER = 0;
    public static final int TYPE_AI = 1;

    private String content;
    private int type;
    private String time;
    private boolean isLoading;

    public ChatMessage(String content, int type) {
        this.content = content;
        this.type = type;
        this.time = new SimpleDateFormat("HH:mm", Locale.getDefault())
                .format(new Date());
        this.isLoading = false;
    }

    // Getters & Setters
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public int getType() { return type; }
    public String getTime() { return time; }
    public boolean isLoading() { return isLoading; }
    public void setLoading(boolean loading) { isLoading = loading; }
}
```

---

## 第五步：消息适配器

`ChatAdapter.java`
```java
public class ChatAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {

    private List<ChatMessage> messages;
    private Context context;

    public ChatAdapter(Context context, List<ChatMessage> messages) {
        this.context = context;
        this.messages = messages;
    }

    @Override
    public int getItemViewType(int position) {
        return messages.get(position).getType();
    }

    @Override
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        if (viewType == ChatMessage.TYPE_USER) {
            View view = LayoutInflater.from(context)
                    .inflate(R.layout.item_message_user, parent, false);
            return new UserViewHolder(view);
        } else {
            View view = LayoutInflater.from(context)
                    .inflate(R.layout.item_message_ai, parent, false);
            return new AiViewHolder(view);
        }
    }

    @Override
    public void onBindViewHolder(RecyclerView.ViewHolder holder, int position) {
        ChatMessage message = messages.get(position);
        if (holder instanceof UserViewHolder) {
            ((UserViewHolder) holder).bind(message);
        } else {
            ((AiViewHolder) holder).bind(message);
        }
    }

    @Override
    public int getItemCount() { return messages.size(); }

    //用户消息ViewHolder
    static class UserViewHolder extends RecyclerView.ViewHolder {
        TextView tvMessage, tvTime;

        UserViewHolder(View itemView) {
            super(itemView);
            tvMessage = itemView.findViewById(R.id.tv_message);
            tvTime = itemView.findViewById(R.id.tv_time);
        }

        void bind(ChatMessage message) {
            tvMessage.setText(message.getContent());
            tvTime.setText(message.getTime());
        }
    }

    // AI消息ViewHolder
    static class AiViewHolder extends RecyclerView.ViewHolder {
        TextView tvMessage, tvTime;

        AiViewHolder(View itemView) {
            super(itemView);
            tvMessage = itemView.findViewById(R.id.tv_message);
            tvTime = itemView.findViewById(R.id.tv_time);
        }

        void bind(ChatMessage message) {
            tvMessage.setText(message.getContent());
            tvTime.setText(message.getTime());
        }
    }

    public void addMessage(ChatMessage message) {
        messages.add(message);
        notifyItemInserted(messages.size() - 1);
    }

    public void updateLastMessage(String content) {
        if (!messages.isEmpty()) {
            messages.get(messages.size() - 1).setContent(content);
            notifyItemChanged(messages.size() - 1);
        }
    }
}
```

---

## 第六步：AI请求工具类

`AiApiHelper.java`
```java
public class AiApiHelper {

    // 使用DeepSeek API（可替换为其他大模型）
    private static final String API_URL = "https://api.deepseek.com/v1/chat/completions";
    private static final String API_KEY = "你的API_KEY"; // 替换为你的Key

    // 系统提示词（限定AI角色）
    private static final String SYSTEM_PROMPT =
            "你是一位专业的医院AI健康助手，名叫「健康小助手」。" +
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
            "- 回答用中文";

    public interface AiCallback {
        void onSuccess(String response);
        void onError(String error);
    }

    public static void sendMessage(List<ChatMessage> history, String userMessage, AiCallback callback) {
        OkHttpClient client = new OkHttpClient.Builder()
                .connectTimeout(30, TimeUnit.SECONDS)
                .readTimeout(60, TimeUnit.SECONDS)
                .build();

        // 构建消息历史
        JsonArray messages = new JsonArray();

        // 系统消息
        JsonObject systemMsg = new JsonObject();
        systemMsg.addProperty("role", "system");
        systemMsg.addProperty("content", SYSTEM_PROMPT);
        messages.add(systemMsg);

        // 历史消息（最多保留10条）
        int start = Math.max(0, history.size() - 10);
        for (int i = start; i < history.size(); i++) {
            ChatMessage msg = history.get(i);
            JsonObject historyMsg = new JsonObject();
            historyMsg.addProperty("role",
                    msg.getType() == ChatMessage.TYPE_USER ? "user" : "assistant");
            historyMsg.addProperty("content", msg.getContent());
            messages.add(historyMsg);
        }

        // 当前用户消息
        JsonObject userMsg = new JsonObject();
        userMsg.addProperty("role", "user");
        userMsg.addProperty("content", userMessage);
        messages.add(userMsg);

        // 构建请求体
        JsonObject requestBody = new JsonObject();
        requestBody.addProperty("model", "deepseek-chat");
        requestBody.add("messages", messages);
        requestBody.addProperty("temperature", 0.7);
        requestBody.addProperty("max_tokens", 1000);

        Request request = new Request.Builder()
                .url(API_URL)
                .post(RequestBody.create(
                        requestBody.toString(),
                        MediaType.parse("application/json")))
                .addHeader("Authorization", "Bearer " + API_KEY)
                .addHeader("Content-Type", "application/json")
                .build();

        client.newCall(request).enqueue(new Callback() {
            @Override
            public void onFailure(Call call, IOException e) {
                callback.onError("网络连接失败：" + e.getMessage());
            }

            @Override
            public void onResponse(Call call, Response response) throws IOException {
                if (!response.isSuccessful()) {
                    callback.onError("请求失败：" + response.code());
                    return;
                }
                try {
                    String body = response.body().string();
                    JsonObject json = JsonParser.parseString(body).getAsJsonObject();
                    String content = json.getAsJsonArray("choices")
                            .get(0).getAsJsonObject()
                            .getAsJsonObject("message")
                            .get("content").getAsString();
                    callback.onSuccess(content);
                } catch (Exception e) {
                    callback.onError("解析失败：" + e.getMessage());
                }
            }
        });
    }
}
```

---

## 第七步：AI Activity

`AiAssistantActivity.java`
```java
public class AiAssistantActivity extends AppCompatActivity {

    private RecyclerView rvMessages;
    private EditText etInput;
    private ImageButton btnSend, btnBack, btnClear;
    private LinearLayout layoutTyping;
    private ChatAdapter adapter;
    private List<ChatMessage> messageList;

    // 快捷提问
    private Chip chipSymptom, chipDepartment, chipMedicine, chipHealth, chipReport;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_ai_assistant);

        initViews();
        initRecyclerView();
        setupListeners();
        showWelcomeMessage();
    }

    private void initViews() {
        rvMessages = findViewById(R.id.rv_messages);
        etInput = findViewById(R.id.et_input);
        btnSend = findViewById(R.id.btn_send);
        btnBack = findViewById(R.id.btn_back);
        btnClear = findViewById(R.id.btn_clear);
        layoutTyping = findViewById(R.id.layout_typing);
        chipSymptom = findViewById(R.id.chip_symptom);
        chipDepartment = findViewById(R.id.chip_department);
        chipMedicine = findViewById(R.id.chip_medicine);
        chipHealth = findViewById(R.id.chip_health);
        chipReport = findViewById(R.id.chip_report);
    }

    private void initRecyclerView() {
        messageList = new ArrayList<>();
        adapter = new ChatAdapter(this, messageList);
        LinearLayoutManager layoutManager = new LinearLayoutManager(this);
        layoutManager.setStackFromEnd(true);
        rvMessages.setLayoutManager(layoutManager);
        rvMessages.setAdapter(adapter);
    }

    private void setupListeners() {
        // 返回按钮
        btnBack.setOnClickListener(v -> finish());

        // 清空对话
        btnClear.setOnClickListener(v -> {
            new AlertDialog.Builder(this)
                    .setTitle("清空对话")
                    .setMessage("确定要清空所有对话记录吗？")
                    .setPositiveButton("确定", (dialog, which) -> {
                        messageList.clear();
                        adapter.notifyDataSetChanged();
                        showWelcomeMessage();
                    })
                    .setNegativeButton("取消", null)
                    .show();
        });

        // 发送按钮
        btnSend.setOnClickListener(v -> sendMessage());

        // 键盘发送
        etInput.setOnEditorActionListener((v, actionId, event) -> {
            if (actionId == EditorInfo.IME_ACTION_SEND) {
                sendMessage();
                return true;
            }
            return false;
        });

        // 快捷提问
        chipSymptom.setOnClickListener(v ->
                etInput.setText("我最近出现了以下症状，请帮我分析："));
        chipDepartment.setOnClickListener(v ->
                etInput.setText("我应该挂哪个科室？我的情况是："));
        chipMedicine.setOnClickListener(v ->
                etInput.setText("我想咨询一下关于用药的问题："));
        chipHealth.setOnClickListener(v ->
                etInput.setText("请给我一些健康建议，关于："));
        chipReport.setOnClickListener(v ->
                etInput.setText("帮我解读一下这个检查报告指标："));
    }

    private void showWelcomeMessage() {
        String welcome = "您好！我是AI健康助手 🏥\n\n" +
                "我可以帮您：\n" +
                "•🤒 分析症状，推荐就诊科室\n" +
                "• 💊 解答用药相关问题\n" +
                "• 📋 解读化验报告指标\n" +
                "• ❤️ 提供日常健康建议\n\n" +
                "请注意：AI建议仅供参考，\n不能替代专业医生诊断。\n\n请问有什么可以帮您？";
        adapter.addMessage(new ChatMessage(welcome, ChatMessage.TYPE_AI));
        scrollToBottom();
    }

    private void sendMessage() {
        String input = etInput.getText().toString().trim();
        if (TextUtils.isEmpty(input)) return;

        // 添加用户消息
        adapter.addMessage(new ChatMessage(input, ChatMessage.TYPE_USER));
        etInput.setText("");
        scrollToBottom();

        // 显示正在输入
        layoutTyping.setVisibility(View.VISIBLE);
        btnSend.setEnabled(false);

        // 调用AI接口
        AiApiHelper.sendMessage(messageList, input, new AiApiHelper.AiCallback() {
            @Override
            public void onSuccess(String response) {
                runOnUiThread(() -> {
                    layoutTyping.setVisibility(View.GONE);
                    btnSend.setEnabled(true);
                    adapter.addMessage(new ChatMessage(response, ChatMessage.TYPE_AI));
                    scrollToBottom();
                });
            }

            @Override
            public void onError(String error) {
                runOnUiThread(() -> {
                    layoutTyping.setVisibility(View.GONE);
                    btnSend.setEnabled(true);
                    adapter.addMessage(new ChatMessage(
                            "抱歉，连接出现问题，请稍后重试。\n错误：" + error,
                            ChatMessage.TYPE_AI));
                    scrollToBottom();
                });
            }
        });
    }

    private void scrollToBottom() {
        rvMessages.post(() ->
                rvMessages.smoothScrollToPosition(adapter.getItemCount() - 1));
    }
}
```

---

## 第八步：在HomeActivity 添加入口

```java
// 在 HomeActivity 中添加AI按钮跳转
Button btnAiAssistant = findViewById(R.id.btn_ai_assistant);
btnAiAssistant.setOnClickListener(v -> {
    startActivity(new Intent(HomeActivity.this, AiAssistantActivity.class));
});
```

在 `activity_home.xml` 的功能卡片区域添加：
```xml
<!-- AI健康助手卡片 -->
<com.google.android.material.card.MaterialCardView
    android:id="@+id/card_ai"
    android:layout_width="match_parent"
    android:layout_height="wrap_content"
    app:cardCornerRadius="12dp"
    app:cardElevation="2dp"
    app:cardBackgroundColor="#EEF6FF"
    android:layout_marginBottom="12dp">

    <LinearLayout
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:orientation="horizontal"
        android:padding="16dp"
        android:gravity="center_vertical">

        <ImageView
            android:layout_width="40dp"
            android:layout_height="40dp"
            android:src="@drawable/ic_ai"
            android:contentDescription="AI图标"/>

        <LinearLayout
            android:layout_width="0dp"
            android:layout_height="wrap_content"
            android:layout_weight="1"
            android:orientation="vertical"
            android:layout_marginStart="12dp">

            <TextView
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="AI 健康助手"
                android:textColor="@color/hospital_dark_blue"
                android:textSize="16sp"
                android:textStyle="bold"/>

            <TextView
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="智能问诊 · 症状分析 · 健康建议"
                android:textColor="#666666"
                android:textSize="12sp"
                android:layout_marginTop="2dp"/>
        </LinearLayout>

        <Button
            android:id="@+id/btn_ai_assistant"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:text="立即咨询"
            android:textSize="14sp"/>
    </LinearLayout>
</com.google.android.material.card.MaterialCardView>
```

---

## 第九步：AndroidManifest 注册

```xml
<!-- 添加网络权限 -->
<uses-permission android:name="android.permission.INTERNET"/>

<!-- 注册Activity -->
<activity
    android:name=".AiAssistantActivity"
    android:windowSoftInputMode="adjustResize"/>
```

---

## 注意事项

| 项目 | 说明 |
|------|------|
| API Key | 去[DeepSeek官网](https://platform.deepseek.com) 注册获取，费用极低 |
| 安全性 | API Key 建议放在后端，不要直接写在App里 |
| 备选模型 | 可替换为通义千问、文心一言等国内模型 |