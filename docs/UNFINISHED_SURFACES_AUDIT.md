# Unfinished Surfaces Audit

## Audit Basis

Reviewed against the current Swift sources, bundled activity JSON, tests, Xcode/SwiftPM structure, README, and TestFlight notes. This is a planning audit, not a claim that every item was reproduced manually on a signed build.

## Shipped And Evidenced

- Menu bar popover and three-tab Settings UI; beta-feedback tab removed in the interview simplification.
- Four-state focus/break lifecycle and persisted deadlines.
- State/duration selection and recommendation fallback engine.
- Same-day seen/completed/skipped history.
- Notifications, quiet-hour scheduling logic, and reminder opening callback.
- Launch-at-login adapter.
- Bundled 21-item catalog with full measurable coverage validation.
- Codable compatibility defaults and two legacy read paths.
- Complete Phase 2 domain suite covering lifecycle transitions/restoration, quiet hours, persistence compatibility, recommendation passes, and real catalog validation.
- Sandbox/privacy resource files and Xcode archive path.
- Injectable clock/calendar, notification, login-item, catalog, and persistence boundaries; random selection is separated from deterministic candidate policy.
- Actionable notification permission and launch-at-login status UI, including System Settings recovery actions and deterministic adapter/store tests.
- Phase 3 native experience matrix covering all six popover presentations in light/dark appearance, keyboard operation, accessibility semantics, increased contrast, reduced transparency, large text, and alternate accent color.
- Debug-only deterministic UI launch fixtures for idle, focusing, break due, breaking, empty, and catalog-error presentations.
- Phase 4 automated lifecycle hardening: activation, wake, clock/timezone changes, and day rollover trigger immediate runtime/platform reconciliation; reminder mutations deterministically leave zero or one pending request.
- Phase 5 measurable catalog validation and coverage reporting, including every default-filter state-duration intersection, category, intensity, and context-flag counts.
- Phase 5 engineering editorial pre-review removed a breath-holding prompt, strengthened movement safety copy, and filled sparse stiff/ten-minute and social-category coverage.
- Phase 6 unsigned Release product integrity: final metadata, bundled catalog/privacy manifest, sandbox-only entitlements, shared scheme, and Release warnings are inspected by a repeatable preflight script.
- Phase 7 preparation: automated regression is recorded without mislabeling it final, case-study claims are reconciled, capture manifests are required, and support/rollback procedures are documented.
- Phase 8 repository hygiene: `.DS_Store` and tracked editor settings are removed/ignored, stale catalog and architecture claims are reconciled, and legacy migration methods are explicitly retained through the first supported upgrade window.
- Rework Phase 0 release baseline: local tests, local app build, SwiftPM tests, unsigned Release preflight, Debug/Release warning inspection, repository hygiene, release claims, icon dimensions, and six current product-state captures are recorded in `REWORK_PHASE_0_BASELINE.md`.
- Rework Phase 1 completion: catalog and empty-state recovery actions, adaptive large-text layouts, unclipped Reminder settings, 41 recorded appearance/accessibility captures, icon/symbol verification, a 21-item engineering copy review, and named human content approval are recorded in `REWORK_PHASE_1_EVIDENCE.md`. Those July captures predate the September opaque-panel refinement and remain historical evidence rather than current release media.
- Rework Phase 2 engineering checkpoint: dedicated timezone observation, external platform-status reconciliation, privacy-safe integration failure logs, 52 passing tests, and the unavailable signed-build precondition are recorded in `REWORK_PHASE_2_EVIDENCE.md`.
- Rework Phase 3 engineering checkpoint: stable VoiceOver progress semantics, named Settings action nodes, a versioned three-scenario beta packet, 54 passing tests, and the remaining human evidence gates are recorded in `REWORK_PHASE_3_EVIDENCE.md`.
- Rework Phase 4 engineering checkpoint: clean-tree signed-archive creation, strict signature/entitlement/privacy/resource/provenance inspection, 54 passing tests, and the remaining Apple/publication gates are recorded in `REWORK_PHASE_4_EVIDENCE.md`.
- Rework Phase 5 package preparation: concise product narrative, state-machine diagram, 30–45 second script, six-image manifest, and signed-media blockers are recorded in `REWORK_PHASE_5_EVIDENCE.md`.

## Resolved Product Contracts

- Phase 1 transition/restoration behavior and exact deadline semantics are locked in `BEHAVIORAL_CONTRACT.md`.
- Natural break expiry counts as completion; equal quiet endpoints suppress reminders all day; startup auto-focus defaults on.
- Active catalog removal recovers to break due without identity substitution.
- Permission/error copy and catalog identity, coverage, editorial, safety, and removal policies are locked for later implementation/verification.

## P0 — Release Blockers

- None identified statically. A signed archive/security/privacy inspection is still required before this can be confirmed for release.

## P1 — Must Resolve Before Public Release

| Gap | Roadmap destination |
| --- | --- |
| Signed-build notification, login-item, sleep/wake, clock/timezone, midnight, termination, and update scenarios lack recorded manual evidence. | Phase 4.2–4.5 lifecycle matrix in `PHASE_4_EVIDENCE.md` |
| App Store screenshots, published support/privacy URLs, monitored support contact, copyright, reviewer contact, final icon approval, and App Store Connect listing are not evidenced; icon assets and listing/page copy are prepared locally. | Phase 6.3 store presence in `PHASE_6_EVIDENCE.md` |
| Activity catalog engineering pre-review and named human owner sign-off are recorded, but the anonymous 5–8 tester cohort and build-specific beta feedback are not complete. | Rework Phase 3 and Phase 5.3 evidence in `REWORK_PHASE_3_EVIDENCE.md` and `PHASE_5_EVIDENCE.md` |

## P2 — Quality Gaps

| Gap | Roadmap destination |
| --- | --- |
| Native view checks now cover the focus/break actions, Return-key activation, three Settings tabs, disabled controls, light/dark appearance, and larger-text dark layout using a temporary window host; see `INTERVIEW_UI_QA.md`. Exact menu-bar opening, full keyboard traversal, and assistive-technology checks remain outstanding. Older captures predate this UI. | Phase 3 native experience maintenance; capture current candidate before the interview. |
| Release evidence is not organized by build and macOS version. | Phase 4 signed-build evidence and Phase 7.1 final regression |
| No public support intake address or accountable release owner is assigned. | Phase 6.3 store presence and Phase 7.4 support readiness |

## P3 — Candidates After Version 1

- Local explicit preference feedback and category rotation.
- User-authored local activities.
- More granular accessibility/context tags.
- Optional history summary that remains local and avoids streak pressure.

## Explicit Non-Issues

- No backend/API/database: intentional local-first boundary.
- No authentication or billing: intentionally out of scope.
- No analytics: privacy decision, not missing instrumentation.
- No AI generation: catalog reviewability and safety are preferred for version 1.
- Legacy daily-history and reminder-start reads remain intentionally supported and fixture-tested until at least one released migration window and Phase 6.5 upgrade verification are complete. The legacy reminder save helper exists only to construct the compatibility fixture and must not be used by production state mutations.

## Closure Rule

Move an item to shipped only with code/test or signed-build/manual evidence. When deferring an item, name the target phase or mark it candidate/out of scope with rationale.

## Interview Simplification — 5 November 2026

Phase 3 maintenance and Phase 7 demo scope: keep the core local focus/break loop, remove repeated status/help, duplicate Settings/restart controls, office-safe badge, duplicated progress/end-time, beta-feedback tab, and duplicate state/duration Settings editors. Notification setup/recovery remains in Reminder Settings. Legacy settings payloads remain compatible.

State/duration selectors disable during active breaks. Recommendation refreshes preserve active activity identity, shuffle is ignored during breaks, and hard-filter edits refresh idle/focusing suggestions immediately. Launch at login is disabled in Debug/local builds and when platform status is unavailable. Release registration, signing, and public distribution gates remain unchanged.

Apple's SwiftPM build rejected the JSON privacy manifest. It now uses XML property-list format with the same declarations; local scripts validate it using plutil. This is a format correction, not a signed-release privacy approval.

Verification: `./scripts/test-local.sh` passed (21 catalog activities); `./scripts/build-local.sh` passed; `swift test` passed all 56 tests with zero failures. Native visual/manual integration evidence remains outstanding as described above.

Double-check follow-up: break-due error/empty states now expose Start Focus in place of shuffle, preserving timer recovery after removing the header shortcut. The behavioral contract now matches active-break selection locking and the revised action names. Regression tests cover no-activity focus recovery and immediate mindfulness filtering. Follow-up verification: 58 SwiftPM tests pass with zero failures; local test and build scripts pass; diff whitespace checks pass.

Native view QA follow-through is recorded in [INTERVIEW_UI_QA.md](INTERVIEW_UI_QA.md). The original menu-bar-only build remains unchanged and was reopened after testing. This evidence partially closes the UI smoke-test gap without claiming exact menu-bar or signed-build verification.

## Orbit interface · 14 December 2026

The [Phase 3 and Phase 7 development check](ORBIT_UI_QA.md) supersedes the November presentation details. The popover now uses a date-derived countdown, a labeled face selector and a compact locked summary during breaks. Focus minutes round up and update on the existing ticker. Settings includes a menu bar preview. There are no changes to the catalog, persistence format, notification permissions or entitlements.

Local test and build scripts passed. The 61 test bodies passed in a temporary runner. Repeat with XCTest on an Xcode host, and verify menu bar presentation and accessibility on the new interface before sign-off. The portfolio preview uses fixtures. Signed-candidate evidence is still pending.
