# Fidel Keyboard — Setup & Installation

## Requirements
- Xcode 15.0 or later
- macOS 14.0 or later
- iOS deployment target: 17.0+
- Target device: iPhone

## Opening the project
1. Clone or open this folder in Finder.
2. Double-click `FidelKeyboard.xcodeproj` to open in Xcode.
3. Select the `FidelKeyboard` scheme and a simulator (or physical iPhone).
4. Press `Cmd + R` to build and run.

> Note: This sandbox does not include a Swift toolchain or Xcode, so compilation must be
> performed on a Mac with Xcode installed. All Swift source files have been syntax-checked
> with tree-sitter and parse cleanly.

## App targets
| Target | Product | Bundle ID |
|--------|---------|-----------|
| Main app | FidelKeyboard.app | com.fidelkeyboard.app |
| Keyboard extension | FidelKeyboardExtension.appex | com.fidelkeyboard.app.FidelKeyboardExtension |

The keyboard extension is embedded in the main app. Both targets share the `Shared/`
source files (models, language manager, theme manager, suggestion engine, Fidel database)
via their respective compile phases.

## Enabling the keyboard on iPhone
The main app walks the user through these steps (also shown on the **Setup** screen):

1. **Open Settings → General → Keyboard → Keyboards → Add New Keyboard…**
2. Under **Third-Party Keyboards**, select **Fidel Keyboard**.
3. Return to the Keyboards list; **Fidel Keyboard** now appears.
4. Tap **Fidel Keyboard** → **Allow Full Access** (optional).
   - Full Access is **NOT required** for core typing. All typing works locally without it.
   - It is only needed for optional clipboard-paste features.
   - No typed text is ever transmitted off-device.
5. **Switch to Fidel Keyboard:** open any text field, tap the globe key 🌐, and choose
   **Fidel Keyboard** (Amharic or English).

## App Groups / data sharing
Settings are shared between the main app and the keyboard extension via App Group
`group.com.fidelkeyboard.app`. Configure this capability in Xcode for both targets
(Signing & Capabilities → App Groups) before distributing.

## Full Access
The `NSExtensionAttributes.RequiresFullAccess` key is set to `NO` in the extension
Info.plist so the keyboard works without Full Access. Explain clearly in the app and
privacy screen why Full Access would be optional.
