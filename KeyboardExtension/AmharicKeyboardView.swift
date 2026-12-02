import SwiftUI

/// Amharic (Ethiopic/Fidel) keyboard layout with a dynamic Fidel family selector.
struct AmharicKeyboardView: View {
    let onKeyTap: (KeyType) -> Void
    let onLanguageToggle: () -> Void
    let onModeChange: () -> Void
    let isShifted: Bool

    /// Currently active Amharic base character (nil = show placeholder bar).
    let currentBase: Character?

    /// Callback when the user picks a character from the Fidel family selector.
    let onFidelSelect: (Character) -> Void

    @State private var selectedFidel: Character? = nil

    // Amharic base keys arranged in comfortable rows.
    private let baseRows: [[Character]] = [
        ["ሀ","ለ","ሐ","መ","ሠ","ረ"],
        ["ሰ","ሸ","ቀ","በ","ቨ","ተ"],
        ["ቸ","ኀ","ነ","ኘ","አ","ከ"],
        ["ኸ","ወ","ዐ","ዘ","ዠ","የ"],
        ["ደ","ዸ","ጀ","ገ","ጘ","ጠ"],
        ["ጨ","ጰ","ጸ","ፀ","ፈ","ፐ"],
    ]

    private let navRows: [[KeyType]] = [
        [.character("።"), .character("፣"), .character("፤"), .character("፥"), .character("፦"), .backspace],
        [.character("1"), .character("2"), .character("3"), .character("4"), .character("5"), .character("6")],
        [.character("7"), .character("8"), .character("9"), .character("0"), .modeChange, .keyboardToggle],
    ]

    var body: some View {
        VStack(spacing: 0) {
            // ---- Fidel Family Selector Bar ----
            if let base = currentBase, let family = FidelDatabase.family(forBase: base) {
                FidelFamilySelector(
                    family: family,
                    isSelected: { selectedFidel == $0.character },
                    onSelect: { char in
                        selectedFidel = char
                        onFidelSelect(char)
                    }
                )
                .transition(.move(combinedWith: .opacity).animation(.easeInOut(duration: 0.16)))
            } else {
                Spacer().frame(height: 70)
                    .transition(.opacity.animation(.easeInOut(duration: 0.16)))
            }

            Divider().background(Color.separator.opacity(0.35))

            // ---- Base key rows ----
            ForEach(Array(baseRows.enumerated()), id: \.offset) { _, row in
                HStack(spacing: 8) {
                    ForEach(row, id: \.self) { ch in
                        KeyButton(
                            type: .character(String(ch)),
                            isActive: selectedFidel == ch,
                            onTap: {
                                selectedFidel = ch
                                onKeyTap(.character(String(ch)))
                            }
                        )
                    }
                }
                .frame(maxWidth: .infinity)
            }

            // ---- Navigation / number rows ----
            ForEach(Array(navRows.enumerated()), id: \.offset) { _, row in
                HStack(spacing: 8) {
                    ForEach(row, id: \.self) { key in
                        navKeyView(for: key)
                    }
                }
                .frame(maxWidth: .infinity)
            }

            // ---- Bottom row ----
            HStack(spacing: 8) {
                KeyButton(type: .languageToggle, label: "🌐", onTap: onLanguageToggle)
                    .frame(maxWidth: .infinity)

                KeyButton(type: .shift, label: isShifted ? "⇧" : "shift", onTap: {
                    /* shift state managed by controller; refresh handled externally */
                })
                .frame(maxWidth: .infinity)

                KeyButton(type: .space, label: "space", onTap: { onKeyTap(.space) })
                    .frame(maxWidth: .infinity)

                KeyButton(type: .returnKey, label: "return", onTap: { onKeyTap(.returnKey) })
                    .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 6)
        .padding(.bottom, 6)
        .background(Color(UIColor.systemBackground))
        .animation(.easeInOut(duration: 0.2), value: currentBase != nil)
    }

    @ViewBuilder
    private func navKeyView(for key: KeyType) -> some View {
        switch key {
        case .character(let ch):
            KeyButton(type: .character(ch), onTap: { onKeyTap(.character(ch)) })
                .frame(maxWidth: .infinity)
        case .backspace:
            KeyButton(type: .backspace, label: "⌫", onTap: { onKeyTap(.backspace) })
                .frame(maxWidth: .infinity)
        case .modeChange:
            KeyButton(type: .modeChange, label: "123", onTap: onModeChange)
                .frame(maxWidth: .infinity)
        case .keyboardToggle:
            KeyButton(type: .keyboardToggle, label: "🌐", onTap: onLanguageToggle)
                .frame(maxWidth: .infinity)
        default:
            KeyButton(type: .none)
                .frame(maxWidth: .infinity)
        }
    }
}
