import SwiftUI

struct SetupView: View {
    @EnvironmentObject var languageManager: LanguageManager

    var body: some View {
        List {
            Section(header: Text("Enable Fidel Keyboard")) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("1. Open Settings")
                        .font(.headline)
                    Text("Go to Settings → General → Keyboard → Keyboards → Add New Keyboard…")
                        .font(.body)
                    Text("2. Select Fidel Keyboard")
                        .font(.headline)
                    Text("Find “Fidel Keyboard” under Third-Party Keyboards and add it.")
                        .font(.body)
                    Text("3. Allow Full Access (optional)")
                        .font(.headline)
                    Text("Full Access is NOT required. It is only needed if you enable clipboard paste or cloud sync. All typing works locally without it.")
                        .font(.body)
                    Text("4. Switch to Fidel Keyboard")
                        .font(.headline)
                    Text("Tap the globe key 🌐 on any keyboard and choose Fidel Keyboard (Amharic or English).")
                        .font(.body)
                }
                .padding(.vertical, 4)
            }

            Section(header: Text("Current Language")) {
                Picker("Language", selection: Binding(
                    get: { languageManager.current },
                    set: { languageManager.set($0) }
                )) {
                    ForEach(KeyboardLanguage.allCases, id: \.self) { lang in
                        Label(lang.displayName, systemImage: lang == .amharic ? "character" : "keyboard").tag(lang)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                Text("Active: \(languageManager.current.nativeName) \(languageManager.current.flag)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Section(header: Text("Note")) {
                Text("Third-party keyboards do not appear in secure fields (passwords, one-time codes) by iOS design. The system keyboard will be shown automatically in those fields.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
        }
        .navigationTitle("Setup")
        .navigationBarTitleDisplayMode(.inline)
    }
}
