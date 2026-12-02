import SwiftUI

struct PrivacyView: View {
    var body: some View {
        List {
            Section(header: Text("Privacy Policy")) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Fidel Keyboard does not collect, store, or transmit any typed text.")
                        .font(.body)
                    Text("All keystrokes, suggestions, and language preferences are processed locally on your device. Nothing is sent to any server.")
                        .font(.body)
                    Text("We do not access passwords, one-time codes, or secure text fields — iOS shows the system keyboard in those fields automatically.")
                        .font(.body)
                    Text("Full Access is not required for core typing. It is only needed for optional features such as clipboard paste.")
                        .font(.body)
                }
            }

            Section(header: Text("Permissions")) {
                PermissionRow(icon: "keyboard", title: "Keyboard", detail: "Required to display Fidel Keyboard in text fields.")
                PermissionRow(icon: "icloud", title: "Full Access (optional)", detail: "Not required. Only enables clipboard paste and cloud-synced settings.")
            }

            Section(header: Text("Contact")) {
                Link("Privacy contact", destination: URL(string: "https://example.com/privacy")!)
            }
        }
        .navigationTitle("Privacy")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PermissionRow: View {
    let icon: String
    let title: String
    let detail: String
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundColor(.blue).frame(width: 24)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.subheadline.weight(.medium))
                Text(detail).font(.caption).foregroundColor(.secondary)
            }
        }
    }
}
