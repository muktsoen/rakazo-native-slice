import Foundation
import SwiftUI

struct Message: Identifiable, Equatable {
    enum Role { case user, bot }

    let id = UUID()
    let role: Role
    let text: String
    let date: Date

    static let sample: [Message] = [
        .init(role: .user, text: "我刚把 relay 部好了，地址是 poki-relay.w-dylanvan.workers.dev。", date: .now.addingTimeInterval(-540)),
        .init(role: .bot, text: "收到。我打了一次 `status`：\n\n- relay: **ready**\n- runner: **starting**（可用）\n\n手机在线，通道正常。", date: .now.addingTimeInterval(-510)),
        .init(role: .user, text: "那你在手机上建条备忘录试试。", date: .now.addingTimeInterval(-300)),
        .init(role: .bot, text: "建好了：**Poki Demo**，三行 Milk / Eggs / Coffee。\n读屏核对过列表项，修改时间 11:54。", date: .now.addingTimeInterval(-270)),
    ]
}

struct Chat: Identifiable {
    let id = UUID()
    let name: String
    let preview: String
    let time: String
    let unread: Bool
    let working: Bool
    let color: Color

    static let sample: [Chat] = [
        .init(name: "工程师", preview: "建好了：Poki Demo，三行 Milk / Eggs / Coffee。", time: "11:54", unread: false, working: false, color: Theme.botColors[5]),
        .init(name: "Dr. Eggbot", preview: "例程已经改成每天 08:00，异常才出声。", time: "10:20", unread: true, working: false, color: Theme.botColors[6]),
        .init(name: "邮件助理", preview: "三封待你确认的草稿。", time: "昨天", unread: true, working: true, color: Theme.botColors[3]),
        .init(name: "翻译家", preview: "译文已附，未改动术语。", time: "昨天", unread: false, working: false, color: Theme.botColors[1]),
        .init(name: "口腔学术委员会", preview: "PRISMA 流程图数字对不上，差 2 篇。", time: "周一", unread: false, working: false, color: Theme.botColors[7]),
    ]
}
