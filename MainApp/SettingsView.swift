import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var themeManager: KeyboardThemeManager
    @EnvironmentObject var languageManager: LanguageManager

    var body: some View {
        List {
            Section(header: Text("Language")) {
                Picker("Keyboard language", selection: Binding(
                    get: { languageManager.current },
                    set: { languageManager.set($0) }
                )) {
                    ForEach(KeyboardLanguage.allCases, id: \.self) { lang in
                        HStack {
                            Text(lang.flag)
                            Text(lang.displayName)
                        }
                        .tag(lang)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                Text("Remembers your choice and restores it when you open the keyboard.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }

            Section(header: Text("Theme")) {
                Picker("Appearance", selection: Binding(
                    get: { themeManager.theme },
                    set: { themeManager.set($0) }
                )) {
                    ForEach(KeyboardTheme.allCases, id: \.self) { theme in
                        Text(theme.displayName).tag(theme)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                Text("Choose Light, Dark, or follow System appearance.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }

            Section(header: Text("Typing")) {
                Toggle("Autocorrection", isOn: .constant(true))
                Toggle("Predictive typing", isOn: .constant(true))
                Toggle("Key sounds", isOn: .constant(true))
                Toggle("Haptics", isOn: .constant(true))
                Text("Word suggestions appear above the keyboard as you type.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }

            Section(header: Text("About")) {
                NavigationLink(destination: AboutView()) {
                    Label("About Fidel Keyboard", systemImage: "info.circle")
                }
                NavigationLink(destination: PrivacyView()) {
                    Label("Privacy Policy", systemImage: "hand.raised")
                }
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}
