import SwiftUI

extension UIColor {
    convenience init(hex: UInt32, alpha: Double = 1) {
        self.init(
            red: CGFloat((hex >> 16) & 0xFF) / 255,
            green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue: CGFloat(hex & 0xFF) / 255,
            alpha: alpha
        )
    }
}

extension Color {
    init(light: UInt32, dark: UInt32, lightAlpha: Double = 1, darkAlpha: Double = 1) {
        self.init(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: dark, alpha: darkAlpha)
                : UIColor(hex: light, alpha: lightAlpha)
        })
    }
}

/// Semantic tokens lifted from packages/ui-tokens, so the slice speaks the same language.
enum Theme {
    static let background = Color(light: 0xFCFCFC, dark: 0x141414)
    static let card = Color(light: 0xEFEFEF, dark: 0x202020)
    static let dialog = Color(light: 0xFFFFFF, dark: 0x1E1E1E)
    static let foreignFill = Color(light: 0x0B0B0B, dark: 0x5C5C5C)

    static let foreground = Color(light: 0x000000, dark: 0xFFFFFF)
    static let mutedForeground = Color(light: 0x3C3C43, dark: 0xEBEBF5, lightAlpha: 0.70, darkAlpha: 0.60)
    static let faintForeground = Color(light: 0x3C3C43, dark: 0xEBEBF5, lightAlpha: 0.45, darkAlpha: 0.38)

    static let border = Color(light: 0x141414, dark: 0xFCFCFC, lightAlpha: 0.09, darkAlpha: 0.08)
    static let link = Color(light: 0x0C64C1, dark: 0x459FFE)
    static let unread = Color(hex: 0x006CEB)
    static let working = Color(hex: 0x3FA266)
    static let destructive = Color(light: 0xCE2C31, dark: 0xFF9592)

    /// The only hues in the app: one per bot.
    static let botColors: [Color] = [
        Color(hex: 0xE5484D),
        Color(hex: 0xF76B15),
        Color(hex: 0xFFB224),
        Color(hex: 0x30A46C),
        Color(hex: 0x12A594),
        Color(hex: 0x0091FF),
        Color(hex: 0x6E56CF),
        Color(hex: 0xD6409F),
    ]
}

enum Typo {
    static let display = Font.system(size: 32, weight: .semibold)
    static let heading1 = Font.system(size: 26, weight: .semibold)
    static let heading2 = Font.system(size: 21, weight: .semibold)
    static let heading3 = Font.system(size: 18, weight: .semibold)
    static let body = Font.system(size: 17)
    static let bodySmall = Font.system(size: 15)
    static let label = Font.system(size: 13, weight: .medium)
    static let caption = Font.system(size: 12)
}

enum Radius {
    static let control: CGFloat = 9
    static let inset: CGFloat = 11
    static let row: CGFloat = 13
    static let card: CGFloat = 16
    static let bubble: CGFloat = 19
    static let sheet: CGFloat = 28
}

extension Color {
    init(hex: UInt32, alpha: Double = 1) {
        self.init(uiColor: UIColor(hex: hex, alpha: alpha))
    }
}
