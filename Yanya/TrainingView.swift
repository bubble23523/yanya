//
//  TrainingView.swift
//  Yanya
//
//  Created by Moose on 2025-10-11.
//

import SwiftUI

struct TrainingView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var userName = "用户"
    @State private var userPoints = 150
    @State private var showingShop = false
    @State private var showingTongueTraining = false
    @State private var showingPronunciationTraining = false
    @State private var characterAnimation = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 背景渐变
                LinearGradient(
                    gradient: Gradient(colors: [Color(.systemBackground), Color(.systemGray6).opacity(0.3)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // 顶部用户信息栏
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("欢迎，\(userName)")
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            HStack(spacing: 8) {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                                Text("\(userPoints) 积分")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        
                        Spacer()
                        
                        // 积分商城按钮
                        Button(action: {
                            showingShop = true
                        }) {
                            HStack(spacing: 6) {
                                Image(systemName: "gift.fill")
                                Text("商城")
                            }
                            .font(.caption)
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.orange)
                            .cornerRadius(15)
                        }
                    }
                    .padding(.horizontal, 30)
                    .padding(.top, 20)
                    
                    // 主内容区域
                    VStack(spacing: 40) {
                        Spacer()
                        
                        // 动画角色
                        VStack(spacing: 20) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [.blue.opacity(0.1), .purple.opacity(0.1)]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 200, height: 200)
                                    .scaleEffect(characterAnimation ? 1.1 : 1.0)
                                    .animation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true), value: characterAnimation)
                                
                                Image(systemName: "face.smiling")
                                    .font(.system(size: 80))
                                    .foregroundColor(.blue)
                                    .scaleEffect(characterAnimation ? 1.2 : 1.0)
                                    .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: characterAnimation)
                            }
                            .onAppear {
                                characterAnimation = true
                            }
                            
                            Text("小雅")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)
                            
                            Text("您的专属语言训练助手")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        // 训练选项
                        VStack(spacing: 20) {
                            Text("选择训练类型")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)
                            
                            HStack(spacing: 30) {
                                // 舌部训练
                                Button(action: {
                                    showingTongueTraining = true
                                }) {
                                    VStack(spacing: 15) {
                                        Image(systemName: "mouth.fill")
                                            .font(.system(size: 50))
                                            .foregroundColor(.green)
                                        
                                        Text("舌部训练")
                                            .font(.headline)
                                            .foregroundColor(.primary)
                                        
                                        Text("锻炼舌头灵活性")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                            .multilineTextAlignment(.center)
                                    }
                                    .frame(width: 150, height: 120)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(20)
                                    .shadow(color: .green.opacity(0.2), radius: 8, x: 0, y: 4)
                                }
                                
                                // 发音训练
                                Button(action: {
                                    showingPronunciationTraining = true
                                }) {
                                    VStack(spacing: 15) {
                                        Image(systemName: "waveform")
                                            .font(.system(size: 50))
                                            .foregroundColor(.purple)
                                        
                                        Text("发音训练")
                                            .font(.headline)
                                            .foregroundColor(.primary)
                                        
                                        Text("提升发音准确性")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                            .multilineTextAlignment(.center)
                                    }
                                    .frame(width: 150, height: 120)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(20)
                                    .shadow(color: .purple.opacity(0.2), radius: 8, x: 0, y: 4)
                                }
                            }
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, 30)
                    
                    // 底部返回按钮
                    HStack {
                        Button(action: {
                            dismiss()
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "arrow.left")
                                Text("返回首页")
                            }
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(Color.gray)
                            .cornerRadius(25)
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 30)
                }
            }
        }
        .sheet(isPresented: $showingShop) {
            ShopView(userPoints: $userPoints)
        }
        .sheet(isPresented: $showingTongueTraining) {
            TongueTrainingView()
        }
        .sheet(isPresented: $showingPronunciationTraining) {
            PronunciationTrainingView()
        }
    }
}

// 积分商城视图
struct ShopView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var userPoints: Int
    
    let shopItems = [
        ShopItem(name: "语音包", price: 50, icon: "speaker.wave.2.fill", color: .blue),
        ShopItem(name: "主题皮肤", price: 100, icon: "paintbrush.fill", color: .green),
        ShopItem(name: "训练加速", price: 80, icon: "bolt.fill", color: .orange),
        ShopItem(name: "专属头像", price: 200, icon: "person.circle.fill", color: .purple)
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 20) {
                    ForEach(shopItems, id: \.name) { item in
                        VStack(spacing: 12) {
                            Image(systemName: item.icon)
                                .font(.system(size: 40))
                                .foregroundColor(item.color)
                            
                            Text(item.name)
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            HStack(spacing: 4) {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                                Text("\(item.price)")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            
                            Button("兑换") {
                                purchaseItem(item)
                            }
                            .font(.caption)
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(userPoints >= item.price ? item.color : Color.gray)
                            .cornerRadius(15)
                            .disabled(userPoints < item.price)
                        }
                        .frame(height: 140)
                        .background(Color(.systemGray6))
                        .cornerRadius(15)
                    }
                }
                .padding()
            }
            .navigationTitle("积分商城")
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
    
    private func purchaseItem(_ item: ShopItem) {
        if userPoints >= item.price {
            userPoints -= item.price
            // 这里可以添加购买成功的提示
        }
    }
}

// 舌部训练视图
struct TongueTrainingView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Image(systemName: "mouth.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.green)
                
                Text("舌部训练")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("通过专业的舌部练习，提升您的发音清晰度")
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
                
                VStack(spacing: 15) {
                    Button("开始训练") {
                        // 开始舌部训练
                    }
                    .foregroundColor(.white)
                    .frame(width: 200, height: 50)
                    .background(Color.green)
                    .cornerRadius(25)
                    
                    Button("训练历史") {
                        // 查看训练历史
                    }
                    .foregroundColor(.green)
                    .frame(width: 200, height: 50)
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(25)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("舌部训练")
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

// 发音训练视图
struct PronunciationTrainingView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Image(systemName: "waveform")
                    .font(.system(size: 100))
                    .foregroundColor(.purple)
                
                Text("发音训练")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("通过AI语音识别，帮助您纠正发音问题")
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
                
                VStack(spacing: 15) {
                    Button("开始训练") {
                        // 开始发音训练
                    }
                    .foregroundColor(.white)
                    .frame(width: 200, height: 50)
                    .background(Color.purple)
                    .cornerRadius(25)
                    
                    Button("训练历史") {
                        // 查看训练历史
                    }
                    .foregroundColor(.purple)
                    .frame(width: 200, height: 50)
                    .background(Color.purple.opacity(0.1))
                    .cornerRadius(25)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("发音训练")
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

// 商城物品结构
struct ShopItem {
    let name: String
    let price: Int
    let icon: String
    let color: Color
}

#Preview {
    TrainingView()
}
