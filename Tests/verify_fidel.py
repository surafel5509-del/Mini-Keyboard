#!/usr/bin/env python3
"""Verify the generated FidelDatabase.swift against authoritative Unicode data.

Checks:
  * Every code point in the generated database is assigned in Unicode.
  * Every family member is an Ethiopic syllable.
  * No code point appears in two families.
  * Spec example families match (Unicode-accurate; see docs/TESTING.md notes).
  * Irregular families (not exactly 8 forms) are present and correct.

Run: python3 Tests/verify_fidel.py
"""
import json
import unicodedata
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
db = json.load(open(ROOT / "tools" / "fidel_database.json", encoding="utf-8"))

families = db["families"]
errors = []

# 1. Every member is a real, assigned Ethiopic syllable; no duplicates across families.
seen = {}
for fam in families:
    base = fam["base"]
    for m in fam["members"]:
        cp = m["codePoint"]
        ch = m["char"]
        try:
            name = unicodedata.name(ch)
        except ValueError:
            errors.append(f"UNASSIGNED U+{cp:04X} in family {fam['id']}")
            continue
        if "ETHIOPIC SYLLABLE" not in name:
            errors.append(f"NOT-SYLLABLE U+{cp:04X} ({ch}) in {fam['id']}: {name}")
        if cp in seen:
            errors.append(f"DUPLICATE U+{cp:04X} ({ch}) in {fam['id']} and {seen[cp]}")
        seen[cp] = fam["id"]

# 2. Base character is the first member.
for fam in families:
    if fam["members"][0]["char"] != fam["base"]:
        errors.append(f"BASE-MISMATCH {fam['id']}: base {fam['base']} != first {fam['members'][0]['char']}")

# 3. Spec example families (Unicode-accurate).
spec = {
    "ሀ": ["ሀ","ሁ","ሂ","ሃ","ሄ","ህ","ሆ","ሇ"],   # U+1200-1207; 8th is HOA (ሇ) per Unicode
    "ለ": ["ለ","ሉ","ሊ","ላ","ሌ","ል","ሎ","ሏ"],
    "መ": ["መ","ሙ","ሚ","ማ","ሜ","ም","ሞ","ሟ"],
    "ሰ": ["ሰ","ሱ","ሲ","ሳ","ሴ","ስ","ሶ","ሷ"],
}
# Full accurate ቀ family (13 forms U+1240-124D)
spec["ቀ"] = ["ቀ","ቁ","ቂ","ቃ","ቄ","ቅ","ቆ","ቇ","ቈ","ቊ","ቋ","ቌ","ቍ"]

bybase = {f["base"]: [m["char"] for m in f["members"]] for f in families}
for base, expected in spec.items():
    actual = bybase.get(base, [])
    if actual != expected:
        errors.append(f"FAMILY-MISMATCH {base}: got {''.join(actual)}, expected {''.join(expected)}")

# 4. Irregular family counts (documented).
irregular = {"ቀ": 13, "ቐ": 12, "ኀ": 13, "ከ": 13, "ኸ": 12, "ዐ": 7, "ገ": 13,
             "ፘ": 1, "ፙ": 1, "ፚ": 1}
for fam in families:
    base = fam["base"]
    n = len(fam["members"])
    if base in irregular:
        if n != irregular[base]:
            errors.append(f"IRREGULAR-COUNT {base}: got {n}, expected {irregular[base]}")
    else:
        if n != 8:
            errors.append(f"UNEXPECTED-COUNT {base} ({fam['id']}): {n} forms")

# 5. Totals. Ethiopic block U+1200-137F has 326 assigned syllables.
total_forms = sum(len(f["members"]) for f in families)
if total_forms != db["totalForms"]:
    errors.append(f"TOTAL-MISMATCH: sum={total_forms}, reported={db['totalForms']}")
if total_forms != 326:
    errors.append(f"TOTAL-UNICODE: expected 326 syllables in U+1200-137F, got {total_forms}")

# Report.
print(f"Families: {len(families)}  Forms: {total_forms}")
if errors:
    print(f"\n{len(errors)} ERROR(S):")
    for e in errors:
        print("  -", e)
    sys.exit(1)
else:
    print("\nAll checks passed. FidelDatabase is Unicode-accurate and internally consistent.")
    sys.exit(0)
