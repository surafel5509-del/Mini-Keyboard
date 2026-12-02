import SwiftUI

/// English QWERTY keyboard layout.
struct EnglishKeyboardView: View {
    let onKeyTap: (KeyType) -> Void
    let onLanguageToggle: () -> Void
    let onModeChange: () -> Void
    let isShifted: Bool

    @State private var showCaps = false

    // QWERTY rows (lowercase).
    private let qwertyRows: [[String]] = [
        ["q","w","e","r","t","y","u","i","o","p"],
        ["a","s","d","f","g","h","j","k","l"],
        ["z","x","c","v","b","n","m"],
    ]

    private let numberRow: [String] = ["1","2","3","4","5","6","7","8","9","0"]
    private let symbolRow: [String] = [".",",","!","?","@","#","$","%","&","*"]

    var body: some View {
        VStack(spacing: 0) {
            Divider().background(Color.separator.opacity(0.35))

            // Suggestion bar placeholder row (keeps layout consistent with Amharic).
            Spacer().frame(height: 70)

            ForEach(0..<qwertyRows.count, id: \.self) { rowIdx in
                HStack(spacing: 6) {
                    ForEach(qwertyRows[rowIdx], id: \.self) { letter in
                        let char = isShifted ? letter.uppercased() : letter
                        KeyButton(type: .character(char), onTap: {
                            onKeyTap(.character(char))
                        })
                        .frame(maxWidth: .infinity)
                    }
                }
                .frame(maxWidth: .infinity)
            }

            HStack(spacing: 6) {
                ForEach(numberRow, id: \.self) { num in
                    KeyButton(type: .character(num), onTap: { onKeyTap(.character(num)) })
                        .frame(maxWidth: .infinity)
                }
            }
            .frame(maxWidth: .infinity)

            HStack(spacing: 6) {
                ForEach(symbolRow, id: \.self) { sym in
                    KeyButton(type: .character(sym), onTap: { onKeyTap(.character(sym)) })
                        .frame(maxWidth: .infinity)
                }
            }
            .frame(maxWidth: .infinity)

            // Bottom row: language, shift, space, return
            HStack(spacing: 6) {
                KeyButton(type: .languageToggle, label: "🌐", onTap: onLanguageToggle)
                    .frame(maxWidth: .infinity)

                KeyButton(type: .shift, label: isShifted ? "⇧" : "shift", onTap: { /* handled */ })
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
    }
}
