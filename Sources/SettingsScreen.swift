import SwiftUI

struct SettingsScreen: View {
    @State private var haptics = true
    @State private var streamReplies = true
    @State private var appearance = "系统"

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 14) {
                        Circle()
                            .fill(Theme.botColors[5])
                            .frame(width: 52, height: 52)
                            .overlay(Text("工").font(.system(size: 20, weight: .semibold)).foregroundStyle(.white))
                        VStack(alignment: .leading, spacing: 2) {
                            Text("工程师").font(Typo.heading3)
                            Text("基础设施工程师").font(Typo.bodySmall).foregroundStyle(Theme.mutedForeground)
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("外观") {
                    Picker("主题", selection: $appearance) {
                        Text("系统").tag("系统")
                        Text("浅色").tag("浅色")
                        Text("深色").tag("深色")
                    }
                }

                Section("交互") {
                    Toggle("触感反馈", isOn: $haptics)
                    Toggle("流式输出", isOn: $streamReplies)
                }

                Section("模型") {
                    LabeledContent("默认模型", value: "DeepSeek V4.1")
                    LabeledContent("上下文", value: "1M")
                }

                Section {
                    Button("退出登录", role: .destructive) {}
                }
            }
            .navigationTitle("设置")
        }
    }
}
