# OTPKit · תכנון מסלול

<!-- code-atlas-live-sync-20261221 -->
## קטלוג חי לענף הנוכחי (`upstream-sync/otpkit-20261222`)

- **מאגר:** `davidpovarsky/otpkit` · **ענף:** `upstream-sync/otpkit-20261222` · **בסיס מסונכרן:** `a76b9a5543f3` · **תאריך סנכרון:** `2026-12-21`
- **סה״כ נתיבים במעקב (אחרי ניקיון):** `222` · **תיקיות קוד:** `42`
- **קבצי הקטלוג החי:** [תיקיות מימוש](.github/code-atlas/current/MODULES.md) · [עץ מלא](.github/code-atlas/current/TREE.txt) · [מפתח נתיבים](.github/code-atlas/current/paths.tsv) · [הצהרות קוד](.github/code-atlas/current/symbols.tsv)
- **כללי נקיות וראיות:** [`EVIDENCE_ARCHIVE.md`](EVIDENCE_ARCHIVE.md) · [`.github/workflows/evidence-hygiene-guard.yml`](.github/workflows/evidence-hygiene-guard.yml)

### עץ ברמה העליונה (upstream-sync/otpkit-20261222)

```text
  .github/  (2)
  .gitignore
  .pre-commit-config.yaml
  .swiftlint.yml
  .swiftpm/  (2)
  AGENTS.md
  CLAUDE.md
  CODE_ATLAS.md
  Demo/  (18)
  EVIDENCE_ARCHIVE.md
  LICENSE
  OTPKit/  (186)
  OTPKit.xctestplan
  Package.resolved
  Package.swift
  README.markdown
  UPSTREAM_FORK.md
  docs/  (1)
```

### התפלגות נתיבים (upstream-sync/otpkit-20261222)

| סוג משוער | כמות | דוגמאות |
|---|---:|---|
| מסכים וממשק | 54 | `Demo/OTPKitDemo/OTPDemoViewController.swift` · `Demo/OTPKitDemo/OnboardingViewController.swift` |
| בדיקות | 44 | `OTPKit/Tests/.swiftlint.yml` · `OTPKit/Tests/AdvancedOptionsSheetTests.swift` |
| מודלים וחוזים | 36 | `Demo/OTPKitDemo/models/OTPRegionInfo.swift` · `OTPKit/Sources/OTPKit/Core/Models/Helpers/DebugDescriptionBuilder.swift` |
| מימוש | 31 | `Demo/OTPKitDemo/AppDelegate.swift` · `Demo/OTPKitDemo/SceneDelegate.swift` |
| משאבים ונכסים | 27 | `.gitignore` · `.swiftpm/xcode/package.xcworkspace/contents.xcworkspacedata` |
| שירותים וליבה | 12 | `Demo/OTPKitDemo/DemoGetOffAlertProvider.swift` · `OTPKit/Sources/OTPKit/Core/Alerts/GetOffAlertProvider.swift` |
| בנייה וכלים | 11 | `.github/workflows/evidence-hygiene-guard.yml` · `.github/workflows/test.yaml` |
| תיעוד | 7 | `AGENTS.md` · `CLAUDE.md` |
<!-- /code-atlas-live-sync-20261221 -->

[תיקיות מימוש](.github/code-atlas/MODULES.md) · [עץ מלא](.github/code-atlas/TREE.txt) · [מפתח נתיבים](.github/code-atlas/paths.tsv) · [הצהרות נבחרות](.github/code-atlas/symbols.tsv)

**בחירת גרסה** · המדריך להלן מתייחס לענף ברירת המחדל `main`. לפני עריכה השוו את ענף העבודה ואת מזהה הגרסה. המפה מתעדת את מבנה הפרויקט ואינה מעניקה הרשאות כתיבה.

מדריכים נוספים למבנים אחרים באותו מאגר

- [`feature/hebrew-localization` · 4503e368cb](.github/code-atlas/product/GUIDE.md)

**davidpovarsky/otpkit** · [עץ הגרסה](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/) · 196 נתיבים

`main` · `22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5`

מקור ההשוואה — [OneBusAway/otpkit](https://github.com/OneBusAway/otpkit/tree/776fc1f455faeae4f64c8db598bc924b2d4ffa5f) · 776fc1f455faeae4f64c8db598bc924b2d4ffa5f

## משימה לדוגמה · הצגת מקטע במסלול נסיעה

| תפקיד | מקום בעץ | דוגמה או הצהרה | השוואת הדוגמה |
|---|---|---|---|
| כניסה לספרייה | [`OTPKit/Sources/OTPKit/OTPKit.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/OTPKit.swift) | ↩  | זהה למקור |
| שירות מסלולים | [`OTPKit/Sources/OTPKit/Network`](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Network) | [`OTPKit/Sources/OTPKit/Network/APIService.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Network/APIService.swift) [APIService](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Network/APIService.swift#L12) | זהה למקור |
| דגמי מסלול | [`OTPKit/Sources/OTPKit/Core/Models`](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Models) | [`OTPKit/Sources/OTPKit/Core/Models/Trip.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Models/Trip.swift) [Trip](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Models/Trip.swift#L11) | זהה למקור |
| הצגה | [`OTPKit/Sources/OTPKit/Presentation`](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Presentation) | [`OTPKit/Sources/OTPKit/Presentation/TripPlanner.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Presentation/TripPlanner.swift) [TripPlanner](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Presentation/TripPlanner.swift#L17) | זהה למקור |
| בדיקות | [`OTPKit/Tests`](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests) | [`OTPKit/Tests/SmokeTest.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests/SmokeTest.swift) [smokeTest](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests/SmokeTest.swift#L12) | זהה למקור |

בדקו מסלול עם החלפה, הליכה וכותרת בעברית. לשינוי תרגום חפשו את המפתח במשאבים לפני הוספת לוגיקה.

## איפה משלבים שינוי

| תפקיד | מקום בעץ | דוגמה או הצהרה | השוואת הדוגמה |
|---|---|---|---|
| מפה | [`OTPKit/Sources/OTPKit/Core/Map`](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Map) | [`OTPKit/Sources/OTPKit/Core/Map/LegPolyline.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Map/LegPolyline.swift) [LegPolyline](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Map/LegPolyline.swift#L12) | זהה למקור |
| תרגומים ונכסים | [`OTPKit/Sources/OTPKit/Resources`](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Resources) | [`OTPKit/Sources/OTPKit/Resources/ar.lproj/Localizable.strings`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Resources/ar.lproj/Localizable.strings)  | נתיב משותף שהשתנה |
| הדגמה | [`Demo/OTPKitDemo`](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Demo/OTPKitDemo) | [`Demo/OTPKitDemo/AppDelegate.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Demo/OTPKitDemo/AppDelegate.swift) [AppDelegate](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Demo/OTPKitDemo/AppDelegate.swift#L11) | זהה למקור |

הטבלה מתארת סדר בדיקה מומלץ. הדוגמאות בתיקיות הן נקודות עיון. התאימו את השינוי למחלקה או לממשק הקיימים לאחר בדיקת הקריאות והבעלות.

## לפני כתיבה ובדיקות

1. בדקו את הענף ואת השינויים המקומיים. קראו את הוראות המאגר והוראות התיקיות החלות על הקובץ. 
2. השוו את שורות היעד למקור ולהיסטוריה. שמרו את קוד המקור ואת החוזים הקיימים. הרחבה מקומית שייכת לשכבת הפורק. נתיב חדש או שונה אינו הוכחת בעלות.
3. ודאו שהקובץ נכלל ביעד, בחבילה או ברישום הנכון. [`Package.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Package.swift) · [`Demo/OTPKitDemo.xcodeproj/project.pbxproj`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Demo/OTPKitDemo.xcodeproj/project.pbxproj)
4. התחילו בבדיקה הקרובה לפעולה, שחזרו את המקרה המקורי והוסיפו מקרה גבול. [`OTPKit/Tests`](https://github.com/davidpovarsky/otpkit/tree/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests) · [`OTPKit/Tests/SmokeTest.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests/SmokeTest.swift) · [`OTPKit/Tests/ItineraryTests.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests/ItineraryTests.swift) · [`OTPKit/Tests/ModelEnumsTests.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests/ModelEnumsTests.swift) · [`OTPKit/Tests/OTPKitTestsSetup.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests/OTPKitTestsSetup.swift)
5. ודאו שההפרש כולל רק את השינוי שלכם. תעדו גרסה, קבצים ובדיקות בפועל.

```sh
git status --short --branch
git rev-parse HEAD
git log -5 --oneline -- "OTPKit/Sources/OTPKit/OTPKit.swift"
git diff --check
```

## עץ ברמה העליונה

```text
  .github/  (1)
  .swiftpm/  (2)
  Demo/  (17)
  OTPKit/  (166)
  Package.swift
  docs/  (1)
```

## אינדקס לפי שמות ונתיבים

| סוג משוער | כמות | דוגמאות |
|---|---:|---|
| בדיקות | 33 | [`OTPKit/Tests/SmokeTest.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests/SmokeTest.swift) · [`OTPKit/Tests/ItineraryTests.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Tests/ItineraryTests.swift) |
| בנייה וכלים | 11 | [`Package.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Package.swift) · [`.swiftlint.yml`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/.swiftlint.yml) |
| מימוש נוסף | 23 | [`Demo/OTPKitDemo/AppDelegate.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Demo/OTPKitDemo/AppDelegate.swift) · [`Demo/OTPKitDemo/SceneDelegate.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Demo/OTPKitDemo/SceneDelegate.swift) |
| מצב ובקרים | 6 | [`Demo/OTPKitDemo/OTPDemoViewController.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Demo/OTPKitDemo/OTPDemoViewController.swift) · [`Demo/OTPKitDemo/OnboardingViewController.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/Demo/OTPKitDemo/OnboardingViewController.swift) |
| מודלים וחוזים | 33 | [`OTPKit/Sources/OTPKit/Core/Models/Trip.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Models/Trip.swift) · [`OTPKit/Sources/OTPKit/Core/Models/OTPThemeConfiguration.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Models/OTPThemeConfiguration.swift) |
| מסכים ותצוגה | 45 | [`OTPKit/Sources/OTPKit/Presentation/TripPlanner.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Presentation/TripPlanner.swift) · [`OTPKit/Sources/OTPKit/Core/Map/RouteNameAnnotationView.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Map/RouteNameAnnotationView.swift) |
| שירותים וגישור | 11 | [`OTPKit/Sources/OTPKit/Network/APIService.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Network/APIService.swift) · [`OTPKit/Sources/OTPKit/Network/URLDataLoader.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Network/URLDataLoader.swift) |
| ניווט ופעולות | 1 | [`OTPKit/Sources/OTPKit/Core/Map/MapCoordinator.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Core/Map/MapCoordinator.swift) |
| רכיבי ממשק | 6 | [`OTPKit/Sources/OTPKit/Presentation/TopControls/RouteInputRow.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Presentation/TopControls/RouteInputRow.swift) · [`OTPKit/Sources/OTPKit/Presentation/Buttons/LocationOptionButton.swift`](https://github.com/davidpovarsky/otpkit/blob/22e4f33ee689df8ce46b4ce3d68ef30c8bf5c5c5/OTPKit/Sources/OTPKit/Presentation/Buttons/LocationOptionButton.swift) |

העץ משקף את גרסת המקור שלפני הוספת המדריך. הסיווג האוטומטי הוא כלי איתור. סימוני ההצהרות נלקחו מסריקה טקסטואלית של קובצי מפתח לפי מזהה Git. היקף הבדיקות במדריך הוא המלצה בלבד.
