# Fidel Keyboard — App Store Preparation

## 1. App metadata
- **App Name:** Fidel Keyboard
- **Subtitle:** Amharic + English iPhone Keyboard
- **Category:** Utilities
- **Primary language:** English (with Amharic support)
- **Keywords:** Amharic, Ethiopic, Ge'ez, Fidel, keyboard, አማርኛ, typing

## 2. App Review notes for the reviewer
- This is a **custom keyboard extension**. It requires the user to enable it in
  Settings → General → Keyboard → Keyboards.
- Full Access is **not required** and is disabled (`RequiresFullAccess = NO`).
- No typed text is collected, stored, or transmitted. All processing is local.
- Include the privacy screen and setup instructions in the app so the reviewer can
  verify the flow without enabling the extension.

## 3. Required assets
- App icon: `MainApp/Assets.xcassets/AppIcon.appiconset` (1024×1024 marketing + device sizes).
- Launch screen: `MainApp/LaunchScreen.storyboard`.
- Screenshots for iPhone (6.5", 5.5", 6.1") showing: home screen, setup, keyboard preview (Amharic & English), settings.

## 4. Privacy (App Store Connect)
- Data collection: **None** — no typing data, no personal messages, no passwords.
- Provide a privacy policy URL (the app includes a Privacy screen).

## 5. Build settings to verify before archive
- Set a real `Development Team` in both targets (currently `Manual`/empty).
- Set `PRODUCT_BUNDLE_IDENTIFIER` to your registered IDs.
- Increment `CFBundleVersion` (build) and `MARKETING_VERSION` (1.0.0).
- Keyboard extension: `SKIP_INSTALL = YES`, `RequiresFullAccess = NO`.
- Deployment target: iOS 17.0.

## 6. Submission checklist
- [ ] Archive in Xcode (`Product → Archive`).
- [ ] Validate in Organizer.
- [ ] Upload to App Store Connect.
- [ ] Add screenshots, description, keywords, privacy policy URL.
- [ ] Submit for review.
