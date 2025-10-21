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
    
    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 0) {
                // 主内容区域
                VStack(spacing: 40) {
                    Spacer()
                    
                    // 应用标题
                    VStack(spacing: 20) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 80))
                            .foregroundColor(.blue)
                        
                        Text("欢迎使用 Yanya")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        
                        Text("开始您的精彩体验")
                            .font(.title2)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    // 开始按钮
                    Button(action: {
                        // 开始功能
                        print("开始使用应用")
                    }) {
                        HStack {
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
                    .scaleEffect(1.0)
                    .animation(.easeInOut(duration: 0.1), value: true)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 40)
                
                // 右侧导航栏
                VStack(spacing: 30) {
                    Spacer()
                    
                    // 用户按钮
                    Button(action: {
                        showingUserProfile = true
                    }) {
                        VStack(spacing: 8) {
                            Image(systemName: "person.circle.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.blue)
                            Text("用户")
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        .frame(width: 80, height: 80)
                        .background(Color(.systemGray6))
                        .cornerRadius(20)
                    }
                    
                    // 帮助按钮
                    Button(action: {
                        showingHelp = true
                    }) {
                        VStack(spacing: 8) {
                            Image(systemName: "questionmark.circle.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.green)
                            Text("帮助")
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        .frame(width: 80, height: 80)
                        .background(Color(.systemGray6))
                        .cornerRadius(20)
                    }
                    
                    // 通知按钮
                    Button(action: {
                        showingNotifications = true
                    }) {
                        VStack(spacing: 8) {
                            Image(systemName: "bell.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.orange)
                            Text("通知")
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        .frame(width: 80, height: 80)
                        .background(Color(.systemGray6))
                        .cornerRadius(20)
                    }
                    
                    Spacer()
                }
                .frame(width: 120)
                .padding(.trailing, 20)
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
    }
}

// 用户资料视图
struct UserProfileView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.blue)
                
                Text("用户资料")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("这里将显示用户的个人信息和设置选项")
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
                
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

#Preview {
    ContentView()
}
