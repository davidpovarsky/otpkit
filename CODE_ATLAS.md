# otpkit · מפת קוד וקטלוג מאגר

<!-- code-atlas-live-sync-20261221 -->
## קטלוג חי לענף הנוכחי (`fix/hila-itinerary-fares-20261213`)

- **מאגר:** `davidpovarsky/otpkit` · **ענף:** `fix/hila-itinerary-fares-20261213` · **בסיס מסונכרן:** `1305cbffa250` · **תאריך סנכרון:** `2026-12-21`
- **סה״כ נתיבים במעקב (אחרי ניקיון):** `206` · **תיקיות קוד:** `41`
- **קבצי הקטלוג החי:** [תיקיות מימוש](.github/code-atlas/current/MODULES.md) · [עץ מלא](.github/code-atlas/current/TREE.txt) · [מפתח נתיבים](.github/code-atlas/current/paths.tsv) · [הצהרות קוד](.github/code-atlas/current/symbols.tsv)
- **כללי נקיות וראיות:** [`EVIDENCE_ARCHIVE.md`](EVIDENCE_ARCHIVE.md) · [`.github/workflows/evidence-hygiene-guard.yml`](.github/workflows/evidence-hygiene-guard.yml)

### עץ ברמה העליונה (fix/hila-itinerary-fares-20261213)

```text
  .github/  (2)
  .gitignore
  .pre-commit-config.yaml
  .swiftlint.yml
  .swiftpm/  (2)
  AGENTS.md
  CLAUDE.md
  Demo/  (17)
  EVIDENCE_ARCHIVE.md
  LICENSE
  OTPKit/  (173)
  OTPKit.xctestplan
  Package.resolved
  Package.swift
  README.markdown
  docs/  (1)
```

### התפלגות נתיבים (fix/hila-itinerary-fares-20261213)

| סוג משוער | כמות | דוגמאות |
|---|---:|---|
| מסכים וממשק | 53 | `Demo/OTPKitDemo/OTPDemoViewController.swift` · `Demo/OTPKitDemo/OnboardingViewController.swift` |
| מודלים וחוזים | 35 | `Demo/OTPKitDemo/models/OTPRegionInfo.swift` · `OTPKit/Sources/OTPKit/Core/Models/Helpers/DebugDescriptionBuilder.swift` |
| בדיקות | 34 | `OTPKit/Tests/.swiftlint.yml` · `OTPKit/Tests/FareQuoteTests.swift` |
| מימוש | 31 | `Demo/OTPKitDemo/AppDelegate.swift` · `Demo/OTPKitDemo/SceneDelegate.swift` |
| משאבים ונכסים | 27 | `.gitignore` · `.swiftpm/xcode/package.xcworkspace/contents.xcworkspacedata` |
| בנייה וכלים | 11 | `.github/workflows/evidence-hygiene-guard.yml` · `.github/workflows/test.yaml` |
| שירותים וליבה | 10 | `OTPKit/Sources/OTPKit/Core/Helper/Haptic/HapticManager.swift` · `OTPKit/Sources/OTPKit/Core/Helper/Location/LocationManager.swift` |
| תיעוד | 5 | `AGENTS.md` · `CLAUDE.md` |
<!-- /code-atlas-live-sync-20261221 -->

## לפני כתיבה ובדיקות

1. בדקו את הענף ואת השינויים המקומיים (`git status --short --branch` ו־`git rev-parse HEAD`).
2. קראו את `AGENTS.md` / `CLAUDE.md` ואת `EVIDENCE_ARCHIVE.md` לפני הוספת קבצים.
3. שמרו על הפרדת Upstream/Downstream; אל תשמרו ראיות, לוגים או `.xcresult` בתוך המאגר (שמרו תחת `/mnt/development/projects/agent-evidence/otpkit/` או `.reports/`).
4. ודאו שכל קובץ קוד חדש רשום ב־`Package.swift` / `.xcodeproj` / מניפסט הבנייה המתאים.
