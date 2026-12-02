import SwiftUI

@main
struct FidelKeyboardApp: App {
    @StateObject private var languageManager = LanguageManager.shared
    @StateObject private var themeManager = KeyboardThemeManager.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(languageManager)
                .environmentObject(themeManager)
        }
    }
}
