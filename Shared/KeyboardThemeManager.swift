import Foundation
import SwiftUI

/// Manages keyboard appearance theme.
public final class KeyboardThemeManager: ObservableObject {
    public static let shared = KeyboardThemeManager()

    @Published public private(set) var theme: KeyboardTheme {
        didSet {
            AppGroup.settings.theme = theme
        }
    }

    private init() {
        self.theme = AppGroup.settings.theme
    }

    public func set(_ theme: KeyboardTheme) {
        guard self.theme != theme else { return }
        self.theme = theme
    }

    /// Resolves the effective userInterfaceStyle for the theme.
    public var effectiveColorScheme: ColorScheme? {
        switch theme {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}
