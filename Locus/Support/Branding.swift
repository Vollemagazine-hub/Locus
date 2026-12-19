import SwiftUI

enum LocusThemeOption: String, CaseIterable, Identifiable {
    case teal, purple, red, blue

    var id: String { rawValue }

    var title: String {
        switch self {
        case .teal: return "Türkis (Original)"
        case .purple: return "Lila / Pink"
        case .red: return "Rot"
        case .blue: return "Blau"
        }
    }

    var accent: Color {
        switch self {
        case .teal: return Color(red: 0.35, green: 0.78, blue: 0.72)
        case .purple: return Color(red: 0.62, green: 0.40, blue: 0.95)
        case .red: return Color(red: 0.92, green: 0.28, blue: 0.32)
        case .blue: return Color(red: 0.30, green: 0.55, blue: 1.00)
        }
    }

    var accentSecondary: Color {
        switch self {
        case .teal: return Color(red: 0.95, green: 0.55, blue: 0.28)
        case .purple: return Color(red: 1.00, green: 0.45, blue: 0.70)
        case .red: return Color(red: 0.98, green: 0.60, blue: 0.25)
        case .blue: return Color(red: 0.30, green: 0.85, blue: 0.95)
        }
    }

    var danger: Color {
        switch self {
        case .teal, .blue: return Color(red: 0.92, green: 0.32, blue: 0.36)
        case .purple: return Color(red: 0.95, green: 0.30, blue: 0.30)
        case .red: return Color(red: 0.60, green: 0.10, blue: 0.15)
        }
    }
}

enum LocusTheme {
    static let storageKey = "locusThemeOption"

    static var current: LocusThemeOption {
        LocusThemeOption(rawValue: UserDefaults.standard.string(forKey: storageKey) ?? "") ?? .teal
    }

    static var accent: Color { current.accent }
    static var accentSecondary: Color { current.accentSecondary }
    static var danger: Color { current.danger }

    static let panelStroke = Color.white.opacity(0.12)
    static let statusGood = Color(red: 0.30, green: 0.86, blue: 0.55)
    static let statusWarn = Color(red: 0.98, green: 0.78, blue: 0.28)
    static let statusBad = Color(red: 0.92, green: 0.32, blue: 0.36)
}

enum Branding {
    static let appName = "VolleMagazine Location Switcher"
    static let groupHandle = "@TA7ARIA030"
    static let groupURL = URL(string: "https://t.me/TA7ARIA030")!
}
