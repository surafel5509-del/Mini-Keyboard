import Foundation
import SwiftUI

// MARK: - Supported keyboard languages
public enum KeyboardLanguage: String, CaseIterable, Codable, Sendable {
    case amharic = "am"
    case english = "en"

    public var displayName: String {
        switch self {
        case .amharic: return "Amharic"
        case .english: return "English"
        }
    }

    public var nativeName: String {
        switch self {
        case .amharic: return "አማርኛ"
        case .english: return "English"
        }
    }

    public var flag: String {
        switch self {
        case .amharic: return "🇪🇹"
        case .english: return "🇺🇸"
        }
    }
}

// MARK: - Appearance theme
public enum KeyboardTheme: String, CaseIterable, Codable, Sendable {
    case system = "system"
    case light = "light"
    case dark = "dark"

    public var displayName: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }
}

// MARK: - User settings (shared via App Group)
public struct KeyboardSettings: Codable, Sendable {
    public var language: KeyboardLanguage = .amharic
    public var theme: KeyboardTheme = .system
    public var soundEnabled: Bool = true
    public var hapticsEnabled: Bool = true
    public var autocorrection: Bool = true
    public var predictiveTyping: Bool = true
    public var recentWords: [String] = []

    public init() {}
}

// MARK: - App Group container for sharing settings between app & extension
public enum AppGroup {
    public static let containerIdentifier = "group.com.fidelkeyboard.app"
    public static let userDefaults: UserDefaults? = UserDefaults(suiteName: containerIdentifier)

    public static var settings: KeyboardSettings {
        get {
            guard let defaults = userDefaults,
                  let data = defaults.data(forKey: "keyboardSettings"),
                  let settings = try? JSONDecoder().decode(KeyboardSettings.self, from: data)
            else { return KeyboardSettings() }
            return settings
        }
        set {
            guard let defaults = userDefaults,
                  let data = try? JSONEncoder().encode(newValue)
            else { return }
            defaults.set(data, forKey: "keyboardSettings")
            defaults.synchronize()
        }
    }

    public static var currentLanguage: KeyboardLanguage {
        get { settings.language }
        set {
            var s = settings
            s.language = newValue
            settings = s
        }
    }

    public static func incrementRecentWord(_ word: String) {
        guard !word.isEmpty else { return }
        var s = settings
        if let idx = s.recentWords.firstIndex(of: word) {
            s.recentWords.remove(at: idx)
        }
        s.recentWords.insert(word, at: 0)
        if s.recentWords.count > 50 { s.recentWords.removeLast() }
        settings = s
    }
}

// MARK: - Key type
public enum KeyType: Equatable, Sendable {
    case character(String)
    case backspace
    case space
    case returnKey
    case shift
    case modeChange
    case languageToggle
    case keyboardToggle
    case none
}

// MARK: - Theme colors
public extension Color {
    static let keyBackground = Color(UIColor.secondarySystemBackground)
    static let keyForeground = Color(UIColor.label)
    static let keyShadow = Color.black.opacity(0.12)
    static let keyPressed = Color.blue.opacity(0.35)
    static let accentBlue = Color.blue
}

// MARK: - Text document proxy helper
public extension UITextDocumentProxy {
    func insertTextSafe(_ text: String) {
        guard !text.isEmpty else { return }
        insertText(text)
    }
    func deleteBackward(times: Int = 1) {
        for _ in 0..<times { deleteBackward() }
    }
}
