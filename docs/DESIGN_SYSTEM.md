# Native interface guidelines

See [DESIGN.md](../DESIGN.md) for the visual language and [Orbit UI QA](ORBIT_UI_QA.md) for the development evidence. Keep the menu bar utility compact, readable, and usable with notifications denied.

## Popover

- The popover is 384 points wide, expanding to 480 at accessibility text sizes. Use 20 points of horizontal inset below the full-width timer.
- Show a single countdown and a state label with a system symbol. Ready displays the configured interval. Break due replaces the digits with a prompt. Keep the orbital graphic decorative and hide it from accessibility.
- Pair each check-in face with text. Indicate selection through type weight, underline, color and the accessibility selected trait. Support keyboard focus and left/right navigation. Keep the duration picker native.
- Lead with the activity title and instruction. Follow with the category and Another. During a break, replace both selectors and Another with a locked summary, and increase the instruction size.
- Use a single prominent action with Return as its shortcut. Preserve secondary actions and keep Settings and Quit in the footer. Give unavailable states a recovery action and a usable timer action.
- Keep functional surfaces opaque. Reduce Motion fixes the satellite in place and disables animated number and selection changes. Increased contrast adds outlines to choices and actions.

## Settings

Use a native tab view and grouped forms, 540 × 560 points or 840 × 620 at accessibility sizes. Keep each form scrollable. Reveal custom minutes only for Custom. Keep quiet hours endpoints visible and disabled when suppression is off. Preview the current menu bar label or symbol on System. Put notification and login recovery next to their settings.

## Interaction States

Launch at login is disabled in Debug/local builds and when the platform reports it unavailable, with an explanation. Notification permission and recovery actions live in Reminder Settings.

Required states are idle, focusing, break due, breaking, no eligible activity, invalid catalog, notifications denied, login-item failure, and loading/startup reconciliation. Disabled controls require an understandable reason in nearby context or help text.

## Accessibility Checklist

- Logical VoiceOver reading and keyboard focus order.
- Descriptive labels for timer, Settings, and shuffle controls.
- Settings action buttons expose a named AX button and standard press action.
- No essential information conveyed only by color or animation.
- Full Keyboard Access supports the golden path.
- Text remains legible with increased contrast and larger accessibility sizes.
- Reduce Motion and Reduce Transparency produce stable layouts.
- The countdown exposes a readable accessibility label without a live announcement.
- Target controls meet comfortable macOS hit-area expectations.

## Copy Style

- Use verbs: Start Focus, Take Break, Finish Break, Skip, Reset.
- Avoid moral judgments such as failed, lazy, or missed.
- Avoid clinical promises and diagnosis.
- Explain consequences precisely: quiet hours suppress reminders, not runtime transitions.
- Keep error messages specific and recoverable where possible.

## Visual QA Matrix

- Light and dark appearance.
- Default and non-default accent colors.
- Increased contrast and reduced transparency.
- Small and large text settings.
- Menu bar text on and off.
- Every runtime, empty, permission, and error state.
- 13-inch display and external-display menu bars.
