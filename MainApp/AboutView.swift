import SwiftUI

struct AboutView: View {
    var body: some View {
        List {
            Section {
                VStack(spacing: 12) {
                    Image(systemName: "keyboard.fill")
                        .font(.system(size: 56))
                        .foregroundColor(.blue)
                    Text("Fidel Keyboard")
                        .font(.title2.weight(.bold))
                    Text("Version 1.0.0 · Build 1")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .listRowInsets(EdgeInsets())
                .listRowBackground(Color.clear)
            }

            Section(header: Text("Description")) {
                Text("A professional Amharic (Ethiopic/Ge'ez script) and English iPhone keyboard with a dynamic Fidel family selector, word suggestions, light/dark themes, and local-first privacy.")
                    .font(.body)
            }

            Section(header: Text("Features")) {
                FeatureRow(icon: "character", title: "Dynamic Fidel families", detail: "Tap a base character to see its full family (ሀ → ሀ ሁ ሂ …)")
                FeatureRow(icon: "keyboard", title: "Amharic + English", detail: "Switch instantly between Fidel and QWERTY layouts")
                FeatureRow(icon: "textformat.abc", title: "Word suggestions", detail: "Amharic and English predictions as you type")
                FeatureRow(icon: "sun.max", title: "Light & Dark mode", detail: "System, Light, or Dark appearance")
                FeatureRow(icon: "hand.raised", title: "Privacy first", detail: "Nothing leaves your device. No typing data is collected.")
            }

            Section(header: Text("Supported Scripts")) {
                Text("Ethiopic (Ge'ez) Unicode block U+1200–U+137F — 326 verified syllable forms across 40 Fidel families.")
                    .font(.body)
            }

            Section(header: Text("Legal")) {
                NavigationLink(destination: PrivacyView()) {
                    Label("Privacy Policy", systemImage: "hand.raised")
                }
                Link("App Support", destination: URL(string: "https://example.com/support")!)
            }
        }
        .navigationTitle("About")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let detail: String
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.subheadline.weight(.medium))
                Text(detail).font(.caption).foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}
