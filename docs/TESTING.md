# Fidel Keyboard — Testing Instructions

## What to test
Per the product requirements, verify each of the following on iPhone simulators and,
ideally, physical devices across screen sizes (iPhone SE, 13, 14 Pro, 15 Pro Max).

### 1. Amharic Fidel families (most important feature)
For every base character in `FidelDatabase`:
- Tap a base Amharic character (e.g. ሀ, ለ, መ, ሰ, ቀ).
- Confirm the horizontal Fidel family selector appears above the keyboard.
- Confirm it shows the complete family (e.g. ሀ → ሀ ሁ ሂ ሃ ሄ ህ ሆ ሇ).
- Tap each family character; confirm only that exact Unicode character is inserted
  (not the whole family).
- Tap a different base character; confirm the family bar updates immediately.
- Confirm the last-selected character is preserved while the same base is active.

### 2. Irregular / extended families
Confirm families that do **not** have exactly 8 forms render correctly:
- ቀ (qa): 13 forms (includes qwa series)
- ቐ (qha): 12 forms
- ኀ (xa): 13 forms
- ከ (ka): 13 forms
- ኸ (kxa): 12 forms
- ዐ (pharyngeal): 7 forms (12D7 unassigned — correctly omitted)
- ገ (ga): 13 forms
- ፘ/ፙ/ፚ: single-form families

### 3. English QWERTY
- Standard QWERTY layout, shift toggling, uppercase/lowercase.
- Number row, symbols row, space, backspace, return.
- Punctuation inserts correctly.

### 4. Language switching
- Amharic ↔ English switches instantly.
- The previously selected language is remembered (App Group persistence).
- Typed text is NOT erased when switching.
- Active language is clearly indicated (🇪🇹 / 🇺🇸 and label).

### 5. Editing keys
- Backspace deletes one character per tap.
- Space and Return insert correctly.
- Numbers & symbols keyboard reachable.

### 6. Suggestions
- Word suggestions appear above the keyboard as you type.
- Amharic and English suggestions both work.
- Selecting a suggestion replaces the current word.

### 7. Appearance
- Light mode, Dark mode, System appearance all respected.
- Keyboard extension follows `overrideUserInterfaceStyle`.

### 8. Real-world text fields
- WhatsApp, Messages, Notes, Mail, Safari search.
- Secure fields (passwords, one-time codes): iOS shows the system keyboard — confirm
  Fidel Keyboard does NOT appear there (expected iOS restriction).

### 9. Performance & lifecycle
- Keyboard launches quickly.
- Instant response to key taps during rapid typing.
- No lag opening/closing the Fidel family bar.
- Extension respects memory limits; no crashes on repeated open/close.

## Automated verification (no Xcode required)
Run the database verification script to confirm the Fidel database is internally
consistent and matches authoritative Unicode:

```bash
python3 tools/verify_fidel.py
```

## Known iOS restrictions (documented limitations)
- Third-party keyboards do not appear in secure text fields (passwords/OTP). iOS
  substitutes the system keyboard. This is expected and unavoidable.
- Full Access is required by the system for clipboard paste and some shared-container
  APIs; core typing works without it.
- The extension cannot run arbitrary background networking; all processing is local.
