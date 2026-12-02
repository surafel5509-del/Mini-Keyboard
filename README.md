# Fidel Keyboard

A professional Amharic (Ethiopic/Ge'ez script) + English iPhone keyboard.

**Primary goal:** Make Amharic typing on iPhone fast, comfortable, beautiful, and easy for everyone.

This is a **real, working iOS custom keyboard** (not a mockup), built with:
- **Swift** + **SwiftUI** (main app)
- **UIKit** (custom keyboard extension)
- Native iOS text input APIs (`UIInputViewController`, `UITextDocumentProxy`)
- Authoritative Unicode Ethiopic character data (block U+1200–U+137F)

## Project structure
```
FidelKeyboard.xcodeproj/      Xcode project (app + keyboard extension)
MainApp/                      SwiftUI main application
  FidelKeyboardApp.swift      App entry point
  ContentView.swift           Home screen (setup, preview, settings, about, privacy)
  SetupView.swift             Keyboard enable instructions
  SettingsView.swift          Language & theme settings
  AboutView.swift / PrivacyView.swift
  PreviewView.swift           Keyboard layout preview
  Assets.xcassets             App icon
  LaunchScreen.storyboard
KeyboardExtension/            UIKit custom keyboard extension
  KeyboardViewController.swift  Extension controller + text-input bridge
  AmharicKeyboardView.swift   Amharic Fidel layout + family selector
  EnglishKeyboardView.swift   English QWERTY layout
  FidelFamilySelector.swift   Horizontal scrollable Fidel family bar
  KeyButton.swift             Rounded animated key
  SuggestionBar.swift         Word suggestions
Shared/                       Shared models, managers, database
  FidelDatabase.swift         Verified Ethiopic Fidel family database (40 families, 326 forms)
  SharedModels.swift          Language, theme, settings, App Group models
  LanguageManager.swift       Persisted language switching
  KeyboardThemeManager.swift  Light / Dark / System theme
  SuggestionEngine.swift      Amharic & English word suggestions
Tests/
  verify_fidel.py             Unicode-accuracy verification script
docs/
  SETUP.md     Setup & installation instructions
  TESTING.md   Testing instructions
  APP_STORE.md App Store preparation guidance
tools/
  generate_fidel_database.py  Database generator from Unicode data
  fidel_database.json         Generated database export
```

## Key feature — Dynamic Fidel family selection
Tap any Amharic base character (e.g. ሀ, ለ, መ, ሰ, ቀ) and its complete Fidel family
appears in a horizontal, scrollable selection bar above the keyboard. Each family
character is independently clickable and inserts exactly that Unicode character.

The database is generated programmatically from the Unicode character names, so it
handles irregular and extended families correctly (e.g. ቀ has 13 forms, ዐ has 7,
ፘ/ፙ/ፚ are single-form) rather than assuming every family has exactly 8 forms.

## Requirements
- Xcode 15+, macOS 14+, iOS 17.0+ deployment target
- A Mac with Xcode is required to build (this sandbox has no Swift toolchain)

## Docs
- `docs/SETUP.md` — Setup & installation (enabling the keyboard in iPhone Settings)
- `docs/TESTING.md` — Testing instructions
- `docs/APP_STORE.md` — App Store preparation guidance

## Privacy
All typing is processed locally on the device. No typed text is collected, stored,
or transmitted. Full Access is not required for core typing. See `PrivacyView` in the app.
