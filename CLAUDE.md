# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

OTPKit is an OpenTripPlanner client library for iOS (a OneBusAway / Open Transit Software Foundation project). It provides networking, models, and a complete SwiftUI trip-planning UI that host apps embed over their own map view. Supports OTP 1.x (REST) and OTP 2.x (GTFS GraphQL) servers.

Layout:
- `Package.swift` (repo root) — Swift package; sources at `OTPKit/Sources`, tests at `OTPKit/Tests`. iOS 18+, swift-tools 6.0, but `swiftLanguageModes: [.v5]`.
- `Demo/OTPKitDemo.xcodeproj` — UIKit demo app that depends on the local package.
- Dependencies: SwiftUI-Flow (library), ViewInspector (tests only).

The package is iOS-only (SwiftUI/MapKit/UIKit APIs) — `swift build` / `swift test` on macOS will not work. Always build through xcodebuild with a simulator destination.

## Commands

```bash
# Run all package tests
xcodebuild test -scheme OTPKit -destination 'platform=iOS Simulator,name=iPhone 17 Pro'

# Run a single test file/suite (tests are mostly Swift Testing, a couple XCTest)
xcodebuild test -scheme OTPKit \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  -only-testing:OTPKitTests/TripPlannerViewModelTests

# Lint — CI runs strict mode and fails the build before tests even run
swiftlint --strict
swiftlint --fix
```

CI (`.github/workflows/test.yaml`) runs `swiftlint --strict`, then build-for-testing/test-without-building on **Xcode 26.2**. A local Xcode beta may be newer and more lenient about implicit framework imports — add explicit `import CoreLocation` / `import MapKit` etc. where symbols are used, or CI will fail on code that builds locally.

SwiftLint config is `.swiftlint.yml` (root), with additional rules disabled for tests in `OTPKit/Tests/.swiftlint.yml`.

Optional pre-push hooks via pre-commit (`pre-commit install --hook-type pre-push`) run strict SwiftLint plus the full test suite.

## Architecture

### Entry point and ownership model

`TripPlanner` (`OTPKit/Sources/OTPKit/Presentation/TripPlanner.swift`, `@MainActor`) is the public facade. The host app constructs it with three things it owns:

1. `OTPConfiguration` — server URL, enabled transport modes, theme (`OTPThemeConfiguration`), and a required `searchRegion` (`MKCoordinateRegion`) that scopes location search.
2. An `APIService` implementation.
3. An `OTPMapProvider` implementation.

`TripPlanner` internally wires up `MapCoordinator` and `TripPlannerViewModel`, and `createTripPlannerView(origin:destination:viaPoint:transportMode:chrome:onClose:)` returns the SwiftUI UI (`TripPlannerView`), which the demo hosts in a `PanelHostingController` bottom sheet. `chrome` (`TripPlannerChrome`) decides whether the planner supplies its own `NavigationStack`, title and close button (`.standalone`, the default) or renders the body alone inside navigation the host owns (`.embedded`); an embedded host owns dismissal, leaves `onClose` nil, and calls `TripPlanner.reset()` when it dismisses. Cross-object events flow through `NotificationCenter` (injectable; see `Core/Notifications.swift`).

### The map is inversion-of-control

OTPKit never creates a map. The host app owns the map view and hands OTPKit an `OTPMapProvider` (protocol in `Core/Map/OTPMapProvider.swift`) — `MKMapViewAdapter` is the provided MapKit implementation. All map mutations (routes, annotations, camera) go through `MapCoordinator`, which is the only thing that talks to the provider.

### Networking (`OTPKit/Sources/OTPKit/Network/`)

`APIService` is the protocol for trip planning; both implementations are actors:
- `RestAPIService` — OTP 1.x REST `/plan` API.
- `GraphQLAPIService` — OTP 2.x GTFS GraphQL `plan` query (`GraphQLPlanResponse` for decoding).

The demo picks REST vs GraphQL per region (`OTPRegionInfo.apiType`). Requests go through `URLDataLoader`, which tests replace with `MockDataLoader` to serve JSON fixtures.

Vehicle rental (bikeshare/scooter) is a separate stack: `VehicleRentalSource` (protocol) / `VehicleRentalService` (GraphQL implementation, Sendable) fetch rental stations and free-floating vehicles, filterable by `VehicleFormFactor`. Rental-aware planning uses `viaPoint` on `createTripPlannerView` ("plan a trip using this bike"); OTP servers may require a transit mode (`.transitBikeRental`, not `.bikeRental`) to route through a via point.

### State management

`TripPlannerViewModel` (`ObservableObject`, main-actor) is the single source of truth for the planning flow: origin/destination selection, plan requests via `APIService`, itinerary/leg selection, and driving `MapCoordinator`. Views in `Presentation/` (Sheets for search/directions/advanced options, TopControls, Buttons) all observe it. `Core/TripProgress/` computes live progress along an active itinerary. `UserDefaultsServices` (`Core/Services/`) persists recent locations.

### Tests (`OTPKit/Tests/`)

Predominantly Swift Testing (`@Test`); `RestAPIServiceTests`/comprehensive tests still use XCTest. JSON fixtures live in `OTPKit/Tests/Fixtures` (copied as a package resource) and load via `Helpers/Fixtures.swift`. `MockDataLoader` stubs the network; `MockMapProvider` stubs the map. `LocalizationTests` verifies the 13 `.lproj` string tables in `Resources/` stay in sync — new user-facing strings must be added to all of them.

<!-- itorah-hygiene-and-catalog-policy-20261221 -->
## Repository Cleanliness, Order & Cataloging Rules (Mandatory)

1. **Product Code, Tests & Real Docs Only (`EVIDENCE_ARCHIVE.md`):**
   - Never commit agent evidence, validation captures, QA run outputs, screenshots/videos, or logs into this repository (`evidence/`, `Evidence/`, `Verification/`, `artifacts/`, `reports/`, `docs/**/validation/`, `Documentation/Validation/`, `Documentation/QA/`, `*.log`, `*.stdout`, `*.stderr`, `*.ips`, `*.xcresult/` outside `Tests/`/`Fixtures/`/`testdata/`).
   - Store all evidence outside Git under `/mnt/development/projects/agent-evidence/otpkit/<task>/` or untracked `.reports/`, and cite exact path + `SHA-256` in Asana.
2. **Branch & Structural Order:**
   - Always branch from an up-to-date, cleaned branch that already contains `EVIDENCE_ARCHIVE.md`, `CODE_ATLAS.md`, and `.github/workflows/evidence-hygiene-guard.yml`. Never branch from stale pre-cleanup commits.
   - Never commit duplicate root files (`* (2).*` such as `CLAUDE (2).md`), stray root logs/archives, or new top-level case-sensitivity collisions (`Docs/` vs `docs/`, `Scripts/` vs `scripts/`, `Tools/` vs `tools/`).
   - Keep local worktrees minimal and clean up temporary worktrees after pushing.
3. **Code Cataloging (`CODE_ATLAS.md` & `.github/code-atlas/current/`):**
   - Consult [`CODE_ATLAS.md`](CODE_ATLAS.md) and the live branch catalog ([`MODULES.md`](.github/code-atlas/current/MODULES.md) · [`TREE.txt`](.github/code-atlas/current/TREE.txt) · [`paths.tsv`](.github/code-atlas/current/paths.tsv) · [`symbols.tsv`](.github/code-atlas/current/symbols.tsv)) BEFORE broad searches or structural edits to respect module ownership and Upstream/Downstream boundaries.
   - Refresh the catalog when adding major modules, targets, or long-lived branches (`/mnt/development/tooling/bin/enforce_repo_hygiene_atlas.py`).
4. **Automated Enforcement:**
   - `.gitignore` and [`.github/workflows/evidence-hygiene-guard.yml`](.github/workflows/evidence-hygiene-guard.yml) (running on both `pull_request` and `push`) enforce these rules. Never delete, weaken, or bypass them.
5. **Continuous Sync, Merge & Zero-Loss Rules:**
   - Commit and push scoped work to `origin` at every milestone and before ending any session or handoff; never leave unique code stranded only in local worktrees or `/tmp`.
   - Before starting work and before opening/updating a PR, run `git fetch origin` and merge the active canonical integration base (`git merge --no-edit origin/<base>`) so branches never drift.
   - Never delete a worktree unless `git status --porcelain` is clean AND exact `HEAD` SHA is verified on GitHub (otherwise preserve to `sync/<host>-preserve-<date>/<slug>`). Never force-push shared branches; merges to `main`/release and signing require explicit owner approval.
<!-- /itorah-hygiene-and-catalog-policy-20261221 -->
