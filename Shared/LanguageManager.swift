import Foundation
import SwiftUI

/// Manages the active keyboard language with persistence via App Group.
public final class LanguageManager: ObservableObject {
    public static let shared = LanguageManager()

    @Published public private(set) var current: KeyboardLanguage {
        didSet {
            AppGroup.currentLanguage = current
        }
    }

    private init() {
        self.current = AppGroup.currentLanguage
    }

    public func toggle() {
        current = (current == .amharic) ? .english : .amharic
    }

    public func set(_ language: KeyboardLanguage) {
        guard current != language else { return }
        current = language
    }
}
