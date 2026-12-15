---
name: Focusin
description: A macOS menu bar timer with a planet for each phase and one suggested break.
colors:
  coral: "rgb(100% 43.7% 33.2%)"
  midnight: "rgb(2.8% 8.6% 19.6%)"
  moonlight: "rgb(100% 94.7% 86.4%)"
  night-surface: "rgb(7.9% 11.6% 18%)"
  detail-light: "rgb(31% 36% 45%)"
  detail-dark: "rgb(71% 77% 86%)"
typography:
  timer:
    fontFamily: "SF Pro Rounded, ui-rounded, system-ui"
    fontSize: "46pt"
    fontWeight: 600
    fontFeature: "tnum"
  title:
    fontFamily: "SF Pro Rounded, ui-rounded, system-ui"
    fontWeight: 700
  body:
    fontFamily: "SF Pro, system-ui"
    fontWeight: 400
rounded:
  mood: "10pt"
  action: "11pt"
  banner: "14pt"
spacing:
  instruction: "6pt"
  actions: "10pt"
  section: "14pt"
  inset: "16pt"
  gutter: "20pt"
components:
  timer-header:
    backgroundColor: "{colors.midnight}"
    typography: "{typography.timer}"
  mood-selected:
    backgroundColor: "{colors.coral}"
    size: "32pt"
  button-primary:
    backgroundColor: "{colors.coral}"
    textColor: "{colors.midnight}"
    rounded: "{rounded.action}"
    padding: "0 16pt"
  button-secondary:
    rounded: "{rounded.action}"
    padding: "0 16pt"
  settings-banner:
    backgroundColor: "{colors.midnight}"
    typography: "{typography.title}"
    rounded: "{rounded.banner}"
---

# Focusin

## Overview

**Creative North Star — “Planetarium”**

The countdown sits beside a ringed planet. A small moon travels once around it during each interval. The digits tell you exactly how much time remains.

Below the sky, five faces invite a quick check-in. Once a break starts, the choices disappear and the instruction takes their place.

**Key characteristics**

- A midnight header in both appearances
- A single reading column with room for a complete instruction
- One wide coral action

## Colors

Coral marks the selected face and default action. Midnight ink keeps both legible. Moonlight picks out the rings and satellite. The planet shifts from blue when ready to coral during focus, amber when due and teal during a break.

Use `NSColor.controlBackgroundColor` in light appearance and night-surface in dark. Use the matching detail color for popover metadata and footer links. Increase Contrast promotes them to `.primary`.

## Typography

Use rounded system type for the countdown, app name and activity title. Keep digits monospaced. Switch the title from `.title2` to `.title` and instructions from `.body` to `.title3` during a break. Use `.callout` for metadata.

## Layout

All dimensions are macOS points. Align the timer, question, activity and actions on the same leading gutter. Allow the instruction to wrap vertically.

| Surface | Standard | Accessibility text |
| --- | ---: | ---: |
| Popover width | 384 | 480 |
| Minimum header height | 136 | 158 |
| Countdown size | 46 | 55 |
| Settings frame | 540 × 560 | 840 × 620 |

## Elevation & Depth

Keep the reading surface opaque and flat. A single divider separates choices from the suggestion. Inside the illustration, curved bands, shading and overlapping rings give the planet depth.

## Shapes

Use circular faces and continuous rounded action buttons. The popover header spans the window. In Settings, inset the rounded banner above the native grouped form.

## Components

- **Timer.** Pair white digits or “Break due” with a symbol and state label. Hide the drawing from VoiceOver. Reduce Motion fixes the moon in place and removes digit and mood transitions.
- **Check-in.** Enlarge the selected face by 10%, bold and underline its label, and expose selection to VoiceOver. Support left and right arrows. Use a native segmented picker for duration.
- **Actions.** Give Return to the wide primary button. Keep both session buttons at least 38 points tall. Tint the secondary with 8% primary ink. Add 6% on hover or 16% on press to either button. Increase Contrast adds a one-point outline.
- **Settings.** Keep Reminder, Activities and System in native tabs. Each banner uses a static orbit.

## Do's and Don'ts

- Do keep the state and remaining time understandable with the artwork hidden.
- Don't truncate the activity or repeat the countdown in the instruction.
