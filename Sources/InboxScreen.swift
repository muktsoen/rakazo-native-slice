import SwiftUI

struct InboxScreen: View {
    @State private var chats = Chat.sample
    @State private var query = ""

    private var filtered: [Chat] {
        query.isEmpty ? chats : chats.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(filtered) { chat in
                    NavigationLink {
                        ThreadScreen()
                            .toolbar(.hidden, for: .navigationBar)
                    } label: {
                        ChatRow(chat: chat)
                    }
                    .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            withAnimation { chats.removeAll { $0.id == chat.id } }
                        } label: {
                            Label("删除", systemImage: "trash")
                        }
                    }
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Theme.background)
            .navigationTitle("Bots")
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: "搜索")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                    } label: {
                        Image(systemName: "square.and.pencil")
                            .font(.system(size: 17, weight: .medium))
                    }
                    .tint(Theme.foreground)
                }
            }
        }
    }
}

private struct ChatRow: View {
    let chat: Chat

    var body: some View {
        HStack(spacing: 12) {
            ZStack(alignment: .bottomTrailing) {
                Circle()
                    .fill(chat.color)
                    .frame(width: 44, height: 44)
                    .overlay(
                        Text(String(chat.name.prefix(1)))
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(.white)
                    )
                if chat.working {
                    Circle()
                        .fill(Theme.working)
                        .frame(width: 12, height: 12)
                        .overlay(Circle().strokeBorder(Theme.background, lineWidth: 2))
                        .offset(x: 1, y: 1)
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text(chat.name)
                        .font(Typo.heading3)
                        .foregroundStyle(Theme.foreground)
                    Spacer(minLength: 8)
                    Text(chat.time)
                        .font(Typo.caption)
                        .foregroundStyle(Theme.faintForeground)
                }
                HStack(spacing: 8) {
                    Text(chat.preview)
                        .font(Typo.bodySmall)
                        .foregroundStyle(Theme.mutedForeground)
                        .lineLimit(1)
                    if chat.unread {
                        Circle()
                            .fill(Theme.unread)
                            .frame(width: 9, height: 9)
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}
