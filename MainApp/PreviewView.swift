import SwiftUI

struct PreviewView: View {
    @State private var selectedLanguage: KeyboardLanguage = .amharic

    var body: some View {
        VStack(spacing: 0) {
            Picker("Preview", selection: $selectedLanguage) {
                Text("Amharic").tag(KeyboardLanguage.amharic)
                Text("English").tag(KeyboardLanguage.english)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()

            ScrollView {
                VStack(spacing: 20) {
                    if selectedLanguage == .amharic {
                        amharicPreview
                    } else {
                        englishPreview
                    }
                }
                .padding()
            }

            Divider()

            VStack(spacing: 8) {
                Text("Tap a base Amharic character to open its Fidel family selector.")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text("ሀ → ሀ ሁ ሂ ሃ ሄ ህ ሆ ሗ")
                    .font(.system(size: 24))
                    .foregroundColor(.blue)
            }
            .padding()
        }
        .navigationTitle("Keyboard Preview")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var amharicPreview: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Amharic Layout (Fidel)")
                .font(.headline)
            AmharicKeyboardView(
                onKeyTap: { _ in },
                onLanguageToggle: {},
                onModeChange: {},
                isShifted: false
            )
            .frame(maxHeight: 420)
        }
    }

    private var englishPreview: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("English Layout (QWERTY)")
                .font(.headline)
            EnglishKeyboardView(
                onKeyTap: { _ in },
                onLanguageToggle: {},
                onModeChange: {},
                isShifted: false
            )
            .frame(maxHeight: 420)
        }
    }
}
