# Orbit interface development check · 14 December 2026

Phase 3 covers the native interaction and accessibility changes. Phase 7 covers the demonstration image. Release verification remains separate.

## Development image

[Focusin in light and dark appearances](evidence/orbit/focusin.png) shows two instances of the real SwiftUI popover in a temporary native presentation layout. The surrounding orbit and shadows belong to the presentation. The app opens one popover at a time.

| Field | Detail |
| --- | --- |
| Source | 0.1.0 (1), working tree based on `ebacd3462b2f4843b6e5ea7c22cfb19b6c528a6c` with the Orbit changes |
| Environment | macOS 27.2.1 (26B131), Apple silicon, 2×, standard text |
| Fixture | In-memory Debug stores, Tired, two minutes, Window Breath from the bundled catalog |
| Timer | Focus at 15:36 and active break at 00:44, fixed for the image |
| Usage | Local design and engineering preview. Capture final release media from the signed candidate. |

## Checks performed

- Local type checks, catalog tests (21 activities), local build, and ad hoc bundle signature verification passed.
- SwiftPM could not link the package manifest against the installed Command Line Tools. A direct import also confirmed XCTest was unavailable. A temporary Swift runner executed all 61 test methods with equivalent assertion checks and setup/teardown. All passed. A standard `swift test` run remains outstanding on an Xcode host.
- Rendered all six popover states and three Settings tabs in both appearances using native hosting views. Checked long content and the 240-minute display, including a dark accessibility-size fixture.
- The computer-use service timed out attaching to the windowless menu bar app. A temporary native window hosted the same views with the real ticker and in-memory persistence. Checked mood and duration selection, Another, Return to start a break, locked choices, Finish Break and Skip returning to focus, and the accessible state and time values.
- Opened Settings with Command-comma. Checked all three tabs, the custom interval stepper, quiet hours controls, startup unavailability and the icon-only preview. No notification permission or login changes were requested.

## Remaining verification

Check the actual menu bar popover opening and resizing, full keyboard traversal, VoiceOver speech, increased contrast, reduced transparency, reduced motion, alternate accents, and multiple displays on the new UI. Keep signed lifecycle, distribution and beta checks open. Prior appearance matrices describe earlier builds.
