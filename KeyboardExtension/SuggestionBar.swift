import SwiftUI

/// Horizontal word-suggestion bar shown above the keyboard.
struct SuggestionBar: View {
    let onSuggestionSelected: (String) -> Void

    @State private var currentInput = ""
    @State private var suggestions: [String] = []

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(suggestions, id: \.self) { word in
                    Button(action: { onSuggestionSelected(word) }) {
                        Text(word)
                            .font(.system(size: 17, weight: .medium))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                Capsule().fill(Color.blue.opacity(0.12))
                            )
                            .foregroundColor(.blue)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                Spacer(minLength: 16)
            }
            .padding(.horizontal, 8)
        }
        .frame(height: 44)
        .background(Color(UIColor.secondarySystemBackground))
        .onAppear(perform: refresh)
    }

    private func refresh() {
        // Recompute suggestions whenever input changes. In the extension the
        // input is not directly observable here, so we seed from recent words
        // and keep it lightweight.
        let recents = SuggestionEngine.shared.recentWords(limit: 6)
        suggestions = recents
    }
}
