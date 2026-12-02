import SwiftUI

/// A single keyboard key with rounded shape, shadow, and press animation.
struct KeyButton: View {
    let type: KeyType
    var label: String? = nil
    var isActive: Bool = false
    let onTap: () -> Void

    @State private var isPressed = false

    private var displayLabel: String {
        if let label { return label }
        switch type {
        case .character(let ch): return ch
        case .backspace: return "⌫"
        case .space: return "space"
        case .returnKey: return "return"
        case .shift: return "shift"
        case .languageToggle: return "🌐"
        case .keyboardToggle: return "🌐"
        case .modeChange: return "123"
        case .none: return ""
        }
    }

    var body: some View {
        Text(displayLabel)
            .font(.system(size: keyFontSize, weight: .medium))
            .foregroundColor(keyForeground)
            .frame(maxWidth: .infinity, minHeight: keyHeight)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(keyBackgroundFill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .strokeBorder(keyBorder, lineWidth: 0.5)
            )
            .shadow(color: Color.black.opacity(isPressed ? 0.06 : 0.14),
                    radius: isPressed ? 2 : 6, x: 0, y: isPressed ? 1 : 3)
            .scaleEffect(isPressed ? 0.96 : 1.0)
            .animation(.easeInOut(duration: 0.08), value: isPressed)
            .onTapGesture {
                isPressed = true
                onTap()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.06) {
                    isPressed = false
                }
            }
            .accessibilityLabel(accessibilityLabel)
    }

    // MARK: - Styling
    private var keyFontSize: CGFloat {
        switch type {
        case .space, .returnKey, .shift, .backspace: return 16
        default: return 22
        }
    }

    private var keyHeight: CGFloat { 48 }

    private var keyBackgroundFill: some View {
        if isActive {
            return Color.blue.opacity(0.18)
        }
        if isPressed {
            return Color.blue.opacity(0.30)
        }
        return Color(UIColor.secondarySystemBackground)
    }

    private var keyBorder: Color {
        Color.separator.opacity(0.45)
    }

    private var keyForeground: Color {
        Color(UIColor.label)
    }

    private var accessibilityLabel: String {
        switch type {
        case .character(let ch): return "\(ch) key"
        case .backspace: return "Backspace"
        case .space: return "Space"
        case .returnKey: return "Return"
        case .shift: return "Shift"
        case .languageToggle: return "Language toggle"
        case .keyboardToggle: return "Keyboard toggle"
        case .modeChange: return "Mode change"
        case .none: return "Empty key"
        }
    }
}
