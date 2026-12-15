// THESIS: One check-in leads directly to a practical break.
// OWN-WORLD: A midnight chart, coral orbital mark, five expressive moons and a quiet reading surface.
// STORY: Check the timer, pick a feeling and duration, then give the instruction the whole stage.
// FIRST VIEWPORT: Left-aligned time beside a planet, choices, one suggestion, a wide primary action.
// FORM: Planetarium, direction 7, seed 65213eb8.
// FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, and DESIGN.md
import AppKit
import SwiftUI

struct FocusinPopoverView: View {
    @EnvironmentObject private var store: FocusinStore
    @Environment(\.openSettings) private var openSettings
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.colorScheme) private var scheme
    @Environment(\.colorSchemeContrast) private var contrast

    var body: some View {
        VStack(spacing: 0) {
            TimerHeader()
            VStack(alignment: .leading, spacing: 14) {
                if !store.isBreaking {
                    BreakChoices()
                    Divider()
                }
                suggestion
                actions
                HStack {
                    SettingsLink {
                        Label("Settings", systemImage: "gearshape")
                    }
                    .keyboardShortcut(",", modifiers: .command)
                    Spacer()
                    Button("Quit") { NSApplication.shared.terminate(nil) }
                        .keyboardShortcut("q", modifiers: .command)
                }
                .font(.callout)
                .buttonStyle(.plain)
                .foregroundStyle(secondary)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .frame(width: dynamicTypeSize.isAccessibilitySize ? 480 : 384)
        .background(scheme == .dark ? Color(red: 0.079, green: 0.116, blue: 0.18) : Color(nsColor: .controlBackgroundColor))
    }

    private var secondary: Color {
        if contrast == .increased { return .primary }
        return scheme == .dark ? Color(red: 0.71, green: 0.77, blue: 0.86) : Color(red: 0.31, green: 0.36, blue: 0.45)
    }

    @ViewBuilder
    private var suggestion: some View {
        if let message = store.libraryErrorMessage {
            StateMessage(symbol: "exclamationmark.triangle", title: "Activity library unavailable",
                         message: message, actionTitle: "Try Again", action: store.reloadActivities)
        } else if let activity = store.currentActivity {
            VStack(alignment: .leading, spacing: 6) {
                Text(activity.title)
                    .font(.system(store.isBreaking ? .title : .title2, design: .rounded, weight: .bold))
                    .accessibilityAddTraits(.isHeader)
                Text(activity.instruction)
                    .font(store.isBreaking ? .title3 : .body)
                    .lineSpacing(store.isBreaking ? 4 : 2)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(minHeight: store.isBreaking ? 48 : 36, alignment: .topLeading)

                HStack {
                    Label(activity.category.displayName, systemImage: activity.category.systemImage)
                        .foregroundStyle(secondary)
                    Spacer()
                    if store.isBreaking {
                        Label("\(store.selectedState.label) · \(store.selectedDuration.label)", systemImage: "lock")
                            .foregroundStyle(secondary)
                            .help("Finish or skip to choose your next break.")
                            .accessibilityHint("Finish or skip to choose your next break.")
                    } else {
                        Button(action: store.anotherActivity) {
                            Label("Another", systemImage: "shuffle")
                                .frame(minHeight: 24)
                        }
                        .buttonStyle(.plain)
                        .help("Show another activity")
                        .accessibilityLabel("Show another activity")
                        .accessibilityHint("Marks this suggestion as seen and requests another match")
                    }
                }
                .font(.callout.weight(.medium))
            }
        } else {
            StateMessage(symbol: "magnifyingglass", title: "No matching activity",
                         message: "Adjust your break preferences to see more options.",
                         actionTitle: "Open Break Preferences") {
                store.presentBreakPreferences()
                openSettings()
            }
        }
    }

    private var actions: some View {
        HStack(spacing: 10) {
            switch store.runtimeState {
            case .idle:
                primary("Start Focus", "timer", action: store.startFocusTimer)
                if store.canShowRecommendation {
                    secondaryButton("Take Break", "play.fill", action: store.startBreak)
                }
            case .focusing:
                if store.canShowRecommendation {
                    primary("Take Break", "play.fill", action: store.startBreak)
                    secondaryButton("Reset", "arrow.clockwise", action: store.startFocusTimer)
                        .help("Restart the focus timer")
                } else {
                    primary("Reset", "arrow.clockwise", action: store.startFocusTimer)
                }
            case .breakDue:
                if store.canShowRecommendation {
                    primary("Start Break", "play.fill", action: store.startBreak)
                } else {
                    primary("Start Focus", "timer", action: store.startFocusTimer)
                }
            case .breaking:
                primary("Finish Break", "checkmark", action: store.completeBreak)
                secondaryButton("Skip", "forward.end.fill", action: store.skipActivity)
            }
        }
    }

    private func primary(_ title: String, _ symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: symbol).frame(maxWidth: .infinity)
        }
        .buttonStyle(SessionButtonStyle(primary: true))
        .keyboardShortcut(.defaultAction)
    }

    private func secondaryButton(_ title: String, _ symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: symbol)
        }
        .buttonStyle(SessionButtonStyle(primary: false))
    }
}

private struct TimerHeader: View {
    @EnvironmentObject private var store: FocusinStore
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var phase: OrbitArt.Phase {
        switch store.runtimeState {
        case .idle: .ready
        case .focusing: .focus
        case .breakDue: .due
        case .breaking: .rest
        }
    }

    var body: some View {
        let timer = store.timerReadout
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 7) {
                FocusinMark().frame(width: 18, height: 18)
                Text("Focusin").font(.system(.headline, design: .rounded, weight: .bold))
            }
            .padding(.bottom, 7)

            VStack(alignment: .leading, spacing: 1) {
                if let timer {
                    Text(timer.digits)
                        .font(.system(size: typeSize.isAccessibilitySize ? 55 : 46, weight: .semibold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText(countsDown: true))
                        .animation(reduceMotion ? nil : .easeOut(duration: 0.2), value: timer.seconds)
                } else {
                    Text("Break due")
                        .font(.system(size: typeSize.isAccessibilitySize ? 40 : 33, weight: .bold, design: .rounded))
                        .frame(minHeight: 55)
                }
                Label(store.isBreakDue ? "Time to reset" : store.runtimeStateTitle, systemImage: store.menuBarSystemImage)
                    .font(.body.weight(.medium))
                    .foregroundStyle(Color(red: 0.79, green: 0.85, blue: 0.96))
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(store.runtimeStateTitle)
            .accessibilityValue(timer?.spokenTime ?? "")
        }
        .foregroundStyle(.white)
        .padding(.leading, 20)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, minHeight: typeSize.isAccessibilitySize ? 158 : 136, alignment: .leading)
        .background(alignment: .trailing) {
            OrbitArt(phase: phase, elapsed: timer?.elapsedFraction ?? 1)
                .frame(width: typeSize.isAccessibilitySize ? 254 : 216)
        }
        .background(Color.midnight)
    }
}

private struct BreakChoices: View {
    @EnvironmentObject private var store: FocusinStore
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @SwiftUI.FocusState private var focusedMood: FocusState?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("How do you feel?")
                .font(.headline)
            HStack(spacing: 2) {
                ForEach(FocusState.allCases) { mood in
                    let chosen = mood == store.selectedState
                    Button {
                        if !chosen { store.selectedState = mood }
                    } label: {
                        VStack(spacing: 4) {
                            MoodFace(state: mood, selected: chosen)
                                .frame(width: 32, height: 32)
                                .scaleEffect(chosen ? 1.1 : 1)
                            Text(mood.label)
                                .font(.callout.weight(chosen ? .bold : .regular))
                                .underline(chosen)
                        }
                        .padding(.vertical, 5)
                        .frame(maxWidth: .infinity)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(MoodButtonStyle())
                    .focused($focusedMood, equals: mood)
                    .accessibilityLabel(mood.label)
                    .accessibilityAddTraits(chosen ? .isSelected : [])
                    .onMoveCommand { direction in
                        let moods = FocusState.allCases
                        guard let index = moods.firstIndex(of: mood), direction == .left || direction == .right else { return }
                        let next = moods[(index + (direction == .right ? 1 : -1) + moods.count) % moods.count]
                        focusedMood = next
                        store.selectedState = next
                    }
                }
            }
            .animation(reduceMotion ? nil : .easeOut(duration: 0.18), value: store.selectedState)
            .accessibilityElement(children: .contain)
            .accessibilityLabel("How do you feel?")

            HStack(spacing: 16) {
                Text("Break length").font(.headline)
                Spacer(minLength: 0)
                Picker("Break length", selection: $store.selectedDuration) {
                    ForEach(BreakDuration.allCases) { duration in
                        Text(duration.label).tag(duration)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
                .accessibilityLabel("Break length")
            }
            .padding(.vertical, 2)
        }
    }
}

// Use the property wrapper with both Xcode and standalone command line toolchains.
private typealias HoverState = SwiftUI.State<Bool>

private struct MoodButtonStyle: ButtonStyle {
    @HoverState private var hovering = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(.primary.opacity(configuration.isPressed ? 0.12 : hovering ? 0.06 : 0),
                        in: RoundedRectangle(cornerRadius: 10))
            .onHover { hovering = $0 }
    }
}

private struct SessionButtonStyle: ButtonStyle {
    let primary: Bool
    @HoverState private var hovering = false
    @Environment(\.colorSchemeContrast) private var contrast

    func makeBody(configuration: Configuration) -> some View {
        let shape = RoundedRectangle(cornerRadius: 11, style: .continuous)
        configuration.label
            .font(.body.weight(.semibold))
            .padding(.horizontal, 16)
            .frame(minHeight: 38)
            .foregroundStyle(primary ? Color.midnight : Color.primary)
            .background(primary ? Color.coral : Color.primary.opacity(0.08), in: shape)
            .overlay(shape.fill(Color.primary.opacity(configuration.isPressed ? 0.16 : hovering ? 0.06 : 0)))
            .overlay(shape.strokeBorder(Color.primary, lineWidth: contrast == .increased ? 1 : 0))
            .contentShape(shape)
            .onHover { hovering = $0 }
    }
}

private struct StateMessage: View {
    let symbol: String
    let title: String
    let message: String
    let actionTitle: String
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: symbol).font(.headline)
            Text(message).fixedSize(horizontal: false, vertical: true)
            Button(actionTitle, action: action)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private extension ActivityCategory {
    var displayName: String {
        switch self {
        case .move:
            return "Movement"
        case .mind:
            return "Mind"
        case .desk:
            return "Desk"
        case .focus:
            return "Focus"
        case .social:
            return "Social"
        }
    }

    var systemImage: String {
        switch self {
        case .move:
            return "figure.walk"
        case .mind:
            return "brain.head.profile"
        case .desk:
            return "desktopcomputer"
        case .focus:
            return "scope"
        case .social:
            return "person.2"
        }
    }
}
