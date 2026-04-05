import requests
import json

# 后端API地址
BASE_URL = "http://localhost:8080"

def create_test_appointment():
    """创建测试预约"""
    try:
        response = requests.post(f"{BASE_URL}/api/appointments/test/create")
        if response.status_code == 200:
            print("✅ 测试预约创建成功:", response.text)
        else:
            print("❌ 创建失败:", response.status_code, response.text)
    except Exception as e:
        print("❌ 请求失败:", str(e))

def test_appointments():
    """测试预约查询"""
    try:
        # 测试未来待处理预约
        response = requests.get(f"{BASE_URL}/api/appointments/doctor/D20260001/upcoming-pending")
        print("🔍 未来待处理预约查询结果:")
        print("状态码:", response.status_code)
        if response.status_code == 200:
            data = response.json()
            print("数据条数:", len(data))
            print("数据内容:", json.dumps(data, indent=2, ensure_ascii=False))
        else:
            print("响应内容:", response.text)
            
        # 测试调试接口
        print("\n🔍 调试接口查询结果:")
        response = requests.get(f"{BASE_URL}/api/appointments/doctor/D20260001/debug")
        print("状态码:", response.status_code)
        if response.status_code == 200:
            data = response.json()
            print("数据条数:", len(data))
            print("数据内容:", json.dumps(data, indent=2, ensure_ascii=False))
        else:
            print("响应内容:", response.text)
            
    except Exception as e:
        print("❌ 查询失败:", str(e))

if __name__ == "__main__":
    print("=== 开始测试预约功能 ===")
    
    # 1. 创建测试预约
    print("\n1. 创建测试预约...")
    create_test_appointment()
    
    # 2. 测试查询功能
    print("\n2. 测试查询功能...")
    test_appointments()
    
    print("\n=== 测试完成 ===")