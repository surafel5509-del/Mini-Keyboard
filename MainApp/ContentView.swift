import SwiftUI

struct ContentView: View {
    @EnvironmentObject var languageManager: LanguageManager
    @EnvironmentObject var themeManager: KeyboardThemeManager

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header / branding
                VStack(spacing: 12) {
                    Image(systemName: "keyboard.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    Text("Fidel Keyboard")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                    Text("Amharic + English iPhone Keyboard")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 40)

                List {
                    Section(header: Text("Setup")) {
                        NavigationLink(destination: SetupView()) {
                            Label("Enable Keyboard", systemImage: "keyboard")
                        }
                        NavigationLink(destination: SettingsView()) {
                            Label("Language & Theme", systemImage: "gear")
                        }
                    }

                    Section(header: Text("Preview")) {
                        NavigationLink(destination: PreviewView()) {
                            Label("Keyboard Preview", systemImage: "display")
                        }
                    }

                    Section(header: Text("Information")) {
                        NavigationLink(destination: AboutView()) {
                            Label("About", systemImage: "info.circle")
                        }
                        NavigationLink(destination: PrivacyView()) {
                            Label("Privacy", systemImage: "hand.raised")
                        }
                    }
                }
                .listStyle(InsetGroupedListStyle())

                Text("Version 1.0.0")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .padding(.bottom, 8)
            }
            .navigationTitle("Fidel Keyboard")
        }
    }
}
