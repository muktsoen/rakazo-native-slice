import Combine
import SwiftUI

struct ThreadScreen: View {
    @State private var messages: [Message] = Message.sample
    @State private var draft = ""
    @State private var sending = 0
    @State private var isTyping = false
    @State private var showTyping = true
    @FocusState private var composerFocused: Bool

    private var canSend: Bool {
        !draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 2) {
                    ForEach(Array(messages.enumerated()), id: \.element.id) { index, message in
                        MessageRow(
                            message: message,
                            previous: index > 0 ? messages[index - 1] : nil
                        )
                    }
                    if isTyping {
                        TypingRow()
                            .transition(.opacity.combined(with: .move(edge: .bottom)))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 12)
            }
            .defaultScrollAnchor(.bottom)
            .scrollDismissesKeyboard(.interactively)
            .background(Theme.background)
            .safeAreaInset(edge: .bottom, spacing: 0) { composer }
            .navigationTitle("工程师")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 17, weight: .semibold))
                    }
                    .tint(Theme.foreground)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Circle()
                        .fill(Theme.botColors[5])
                        .frame(width: 28, height: 28)
                        .overlay(Text("工").font(.system(size: 13, weight: .semibold)).foregroundStyle(.white))
                }
            }
            .sensoryFeedback(.impact(weight: .light), trigger: sending)
        }
    }

    private var composer: some View {
        HStack(alignment: .bottom, spacing: 8) {
            TextField("给 工程师 发消息", text: $draft, axis: .vertical)
                .font(Typo.body)
                .lineLimit(1...6)
                .focused($composerFocused)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .background(Theme.dialog, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                        .strokeBorder(Theme.border, lineWidth: 1)
                }

            Button(action: send) {
                Image(systemName: "arrow.up")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Theme.background)
                    .frame(width: 38, height: 38)
                    .background(Theme.foreground, in: Circle())
            }
            .buttonStyle(.plain)
            .disabled(!canSend)
            .opacity(canSend ? 1 : 0.28)
            .animation(.spring(response: 0.28, dampingFraction: 0.8), value: canSend)
        }
        .padding(.horizontal, 12)
        .padding(.top, 8)
        .padding(.bottom, 8)
        .background(.bar)
    }

    private func send() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        draft = ""
        sending += 1
        withAnimation(.spring(response: 0.34, dampingFraction: 0.86)) {
            messages.append(Message(role: .user, text: text, date: .now))
            isTyping = true
        }
        Task {
            try? await Task.sleep(for: .seconds(0.9))
            withAnimation(.spring(response: 0.34, dampingFraction: 0.86)) {
                isTyping = false
                messages.append(
                    Message(
                        role: .bot,
                        text: "收到，正在跑。\n\n这条是演示切片里的假回复，还没接真后端。",
                        date: .now
                    )
                )
            }
        }
    }
}

private struct MessageRow: View {
    let message: Message
    let previous: Message?

    private var isUser: Bool { message.role == .user }
    private var showsAvatar: Bool {
        guard let previous else { return true }
        return previous.role != message.role
    }
    private var tight: Bool {
        guard let previous, previous.role == message.role else { return false }
        return message.date.timeIntervalSince(previous.date) < 180
    }

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            if isUser {
                Spacer(minLength: 56)
            } else {
                avatar.opacity(showsAvatar ? 1 : 0)
                    .frame(width: 26)
            }

            VStack(alignment: .leading, spacing: 3) {
                if showsAvatar {
                    Text(isUser ? "沐春" : "工程师")
                        .font(Typo.label)
                        .foregroundStyle(Theme.mutedForeground)
                        .padding(.leading, 2)
                }
                bubble
                Text(message.date, format: .dateTime.hour().minute())
                    .font(Typo.caption)
                    .foregroundStyle(Theme.faintForeground)
                    .padding(.leading, 2)
            }
            .frame(maxWidth: 300, alignment: isUser ? .trailing : .leading)

            if !isUser { Spacer(minLength: 40) }
        }
        .padding(.top, tight ? 2 : 10)
        .padding(.bottom, tight ? 0 : 2)
        .frame(maxWidth: .infinity, alignment: isUser ? .trailing : .leading)
    }

    private var avatar: some View {
        Circle()
            .fill(Theme.botColors[5])
            .frame(width: 26, height: 26)
            .overlay(
                Text("工")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.white)
            )
    }

    private var bubble: some View {
        Text(rendered)
            .font(Typo.body)
            .foregroundStyle(isUser ? Color.white : Theme.foreground)
            .textSelection(.enabled)
            .padding(.horizontal, 13)
            .padding(.vertical, 8)
            .background(
                isUser ? Theme.foreignFill : Theme.card,
                in: UnevenRoundedRectangle(
                    topLeadingRadius: Radius.bubble,
                    bottomLeadingRadius: isUser ? Radius.bubble : 5,
                    bottomTrailingRadius: isUser ? 5 : Radius.bubble,
                    topTrailingRadius: Radius.bubble,
                    style: .continuous
                )
            )
    }

    private var rendered: AttributedString {
        let options = AttributedString.MarkdownParsingOptions(
            interpretedSyntax: .inlineOnlyPreservingWhitespace
        )
        return (try? AttributedString(markdown: message.text, options: options))
            ?? AttributedString(message.text)
    }
}

private struct TypingRow: View {
    @State private var phase = 0
    private let timer = Timer.publish(every: 0.35, on: .main, in: .common).autoconnect()

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .fill(Theme.faintForeground)
                    .frame(width: 6, height: 6)
                    .opacity(phase == index ? 1 : 0.35)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Theme.card, in: Capsule())
        .padding(.top, 10)
        .onReceive(timer) { _ in
            withAnimation(.easeInOut(duration: 0.25)) { phase = (phase + 1) % 3 }
        }
    }
}
