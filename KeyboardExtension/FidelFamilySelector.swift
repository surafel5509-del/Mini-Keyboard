import SwiftUI

/// Horizontal, scrollable selector showing a Fidel family for a tapped base character.
struct FidelFamilySelector: View {
    let family: FidelFamily
    let isSelected: (String) -> Bool
    let onSelect: (Character) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                // Base character shown first, emphasized.
                KeyButton(
                    type: .character(family.base),
                    label: String(family.base),
                    isActive: true,
                    onTap: { onSelect(family.baseGlyph) }
                )

                ForEach(family.forms, id: \.id) { form in
                    KeyButton(
                        type: .character(form.character),
                        label: String(form.character),
                        isActive: isSelected(form.character),
                        onTap: { onSelect(form.glyph) }
                    )
                }

                Spacer(minLength: 16)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 8)
        }
        .background(Color(UIColor.secondarySystemBackground))
        .animation(.easeInOut(duration: 0.15), value: family.id)
    }
}
