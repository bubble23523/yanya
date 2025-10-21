//
//  ContentView.swift
//  Yanya
//
//  Created by Moose on 2025-10-11.
//

import SwiftUI

struct ContentView: View {
    @State private var showingUserProfile = false
    @State private var showingHelp = false
    @State private var showingNotifications = false
    @State private var showingTraining = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 主内容区域 - 居中显示
                VStack(spacing: 40) {
                    Spacer()
                    
                    // 应用标题
                    VStack(spacing: 20) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 80))
                            .foregroundColor(.blue)
                        
                        Text("欢迎使用 Yanya")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.primary)
                        
                        Text("开始您的精彩体验")
                            .font(.title2)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    // 开始按钮
                    Button(action: {
                        showingTraining = true
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "play.fill")
                            Text("开始")
                                .fontWeight(.semibold)
                        }
                        .font(.title2)
                        .foregroundColor(.white)
                        .frame(width: 200, height: 60)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [.blue, .purple]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(30)
                        .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
                    }
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                // 右侧导航栏
                VStack(spacing: 25) {
                    Spacer()
                    
                    // 用户按钮
                    Button(action: {
                        showingUserProfile = true
                    }) {
                        VStack(spacing: 6) {
                            Image(systemName: "person.circle.fill")
                                .font(.system(size: 35))
                                .foregroundColor(.blue)
                            Text("用户")
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        .frame(width: 70, height: 70)
                        .background(Color(.systemGray6))
                        .cornerRadius(18)
                    }
                    
                    // 帮助按钮
                    Button(action: {
                        showingHelp = true
                    }) {
                        VStack(spacing: 6) {
                            Image(systemName: "questionmark.circle.fill")
                                .font(.system(size: 35))
                                .foregroundColor(.green)
                            Text("帮助")
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        .frame(width: 70, height: 70)
                        .background(Color(.systemGray6))
                        .cornerRadius(18)
                    }
                    
                    // 通知按钮
                    Button(action: {
                        showingNotifications = true
                    }) {
                        VStack(spacing: 6) {
                            Image(systemName: "bell.fill")
                                .font(.system(size: 35))
                                .foregroundColor(.orange)
                            Text("通知")
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        .frame(width: 70, height: 70)
                        .background(Color(.systemGray6))
                        .cornerRadius(18)
                    }
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
                .padding(.trailing, 30)
            }
        }
        .background(
            LinearGradient(
                gradient: Gradient(colors: [Color(.systemBackground), Color(.systemGray6).opacity(0.3)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .sheet(isPresented: $showingUserProfile) {
            UserProfileView()
        }
        .sheet(isPresented: $showingHelp) {
            HelpView()
        }
        .sheet(isPresented: $showingNotifications) {
            NotificationsView()
        }
        .fullScreenCover(isPresented: $showingTraining) {
            TrainingView()
        }
    }
}

// 用户资料视图
struct UserProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isLoggedIn = false
    @State private var showingLogin = false
    @State private var showingRegister = false
    
    var body: some View {
        NavigationView {
            if isLoggedIn {
                // 已登录状态
                VStack(spacing: 30) {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("欢迎回来！")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("您已成功登录")
                        .foregroundColor(.secondary)
                    
                    Button("退出登录") {
                        isLoggedIn = false
                    }
                    .foregroundColor(.red)
                    .padding()
                    
                    Spacer()
                }
                .padding()
                .navigationTitle("用户中心")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("完成") {
                            dismiss()
                        }
                    }
                }
            } else {
                // 未登录状态
                VStack(spacing: 30) {
                    Image(systemName: "person.circle")
                        .font(.system(size: 80))
                        .foregroundColor(.gray)
                    
                    Text("用户登录")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("请登录您的账号或创建新账号")
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    
                    VStack(spacing: 15) {
                        Button("登录账号") {
                            showingLogin = true
                        }
                        .foregroundColor(.white)
                        .frame(width: 200, height: 50)
                        .background(Color.blue)
                        .cornerRadius(25)
                        
                        Button("创建账号") {
                            showingRegister = true
                        }
                        .foregroundColor(.blue)
                        .frame(width: 200, height: 50)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(25)
                    }
                    
                    Spacer()
                }
                .padding()
                .navigationTitle("用户")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("完成") {
                            dismiss()
                        }
                    }
                }
                .sheet(isPresented: $showingLogin) {
                    LoginView(isLoggedIn: $isLoggedIn)
                }
                .sheet(isPresented: $showingRegister) {
                    RegisterView(isLoggedIn: $isLoggedIn)
                }
            }
        }
    }
}

// 帮助视图
struct HelpView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Image(systemName: "questionmark.circle.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.green)
                
                Text("帮助中心")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("这里将提供应用的使用指南和常见问题解答")
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
                
                Spacer()
            }
            .padding()
            .navigationTitle("帮助")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// 通知视图
struct NotificationsView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Image(systemName: "bell.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.orange)
                
                Text("通知中心")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("这里将显示应用的通知和消息")
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
                
                Spacer()
            }
            .padding()
            .navigationTitle("通知")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// 登录视图
struct LoginView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var isLoggedIn: Bool
    @State private var phoneNumber = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                Text("登录账号")
                    .font(.title)
                    .fontWeight(.bold)
                
                VStack(spacing: 20) {
                    // 手机号输入
                    VStack(alignment: .leading, spacing: 8) {
                        Text("手机号")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        TextField("请输入手机号", text: $phoneNumber)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.phonePad)
                    }
                    
                    // 密码输入
                    VStack(alignment: .leading, spacing: 8) {
                        Text("密码")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        SecureField("请输入密码", text: $password)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                }
                .padding(.horizontal, 40)
                
                // 登录按钮
                Button(action: {
                    loginUser()
                }) {
                    if isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Text("登录")
                            .fontWeight(.semibold)
                    }
                }
                .foregroundColor(.white)
                .frame(width: 200, height: 50)
                .background(phoneNumber.count >= 11 && !password.isEmpty ? Color.blue : Color.gray)
                .cornerRadius(25)
                .disabled(phoneNumber.count < 11 || password.isEmpty || isLoading)
                
                Spacer()
            }
            .padding()
            .navigationTitle("登录")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        dismiss()
                    }
                }
            }
            .alert("提示", isPresented: $showAlert) {
                Button("确定") { }
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    private func loginUser() {
        isLoading = true
        
        // 模拟登录过程
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            
            // 简单的验证逻辑
            if phoneNumber.count == 11 && !password.isEmpty {
                isLoggedIn = true
                dismiss()
            } else {
                alertMessage = "请输入正确的手机号和密码"
                showAlert = true
            }
        }
    }
}

// 注册视图
struct RegisterView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var isLoggedIn: Bool
    @State private var phoneNumber = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var verificationCode = ""
    @State private var isLoading = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var canSendCode = true
    @State private var countdown = 0
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 25) {
                    Image(systemName: "person.badge.plus")
                        .font(.system(size: 80))
                        .foregroundColor(.green)
                    
                    Text("创建账号")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    VStack(spacing: 20) {
                        // 手机号输入
                        VStack(alignment: .leading, spacing: 8) {
                            Text("手机号")
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            TextField("请输入手机号", text: $phoneNumber)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.phonePad)
                        }
                        
                        // 验证码输入
                        VStack(alignment: .leading, spacing: 8) {
                            Text("验证码")
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            HStack {
                                TextField("请输入验证码", text: $verificationCode)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.numberPad)
                                
                                Button(action: {
                                    sendVerificationCode()
                                }) {
                                    Text(canSendCode ? "发送验证码" : "\(countdown)秒后重发")
                                        .font(.caption)
                                        .foregroundColor(canSendCode ? .blue : .gray)
                                }
                                .disabled(!canSendCode || phoneNumber.count != 11)
                            }
                        }
                        
                        // 密码输入
                        VStack(alignment: .leading, spacing: 8) {
                            Text("密码")
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            SecureField("请输入密码", text: $password)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                        }
                        
                        // 确认密码输入
                        VStack(alignment: .leading, spacing: 8) {
                            Text("确认密码")
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            SecureField("请再次输入密码", text: $confirmPassword)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                        }
                    }
                    .padding(.horizontal, 40)
                    
                    // 注册按钮
                    Button(action: {
                        registerUser()
                    }) {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Text("创建账号")
                                .fontWeight(.semibold)
                        }
                    }
                    .foregroundColor(.white)
                    .frame(width: 200, height: 50)
                    .background(isFormValid ? Color.green : Color.gray)
                    .cornerRadius(25)
                    .disabled(!isFormValid || isLoading)
                    
                    Spacer(minLength: 50)
        }
        .padding()
            }
            .navigationTitle("注册")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        dismiss()
                    }
                }
            }
            .alert("提示", isPresented: $showAlert) {
                Button("确定") { }
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    private var isFormValid: Bool {
        phoneNumber.count == 11 &&
        !verificationCode.isEmpty &&
        !password.isEmpty &&
        password == confirmPassword &&
        password.count >= 6
    }
    
    private func sendVerificationCode() {
        guard phoneNumber.count == 11 else {
            alertMessage = "请输入正确的手机号"
            showAlert = true
            return
        }
        
        canSendCode = false
        countdown = 60
        
        // 模拟发送验证码
        alertMessage = "验证码已发送到 \(phoneNumber)"
        showAlert = true
        
        // 开始倒计时
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            countdown -= 1
            if countdown <= 0 {
                timer.invalidate()
                canSendCode = true
            }
        }
    }
    
    private func registerUser() {
        isLoading = true
        
        // 模拟注册过程
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            isLoading = false
            
            if isFormValid {
                isLoggedIn = true
                dismiss()
            } else {
                alertMessage = "请检查输入信息是否正确"
                showAlert = true
            }
        }
    }
}

#Preview {
    ContentView()
}
