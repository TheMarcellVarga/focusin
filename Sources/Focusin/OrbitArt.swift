import SwiftUI

extension Color {
    static let midnight = Color(red: 0.028, green: 0.086, blue: 0.196)
    static let coral = Color(red: 1, green: 0.437, blue: 0.332)
    static let moonlight = Color(red: 1, green: 0.947, blue: 0.864)
}

struct FocusinMark: View {
    var body: some View {
        Canvas { context, size in
            context.scaleBy(x: size.width / 24, y: size.height / 24)
            var curve = Path()
            curve.addArc(center: CGPoint(x: 12, y: 12), radius: 9.8,
                         startAngle: .degrees(-95), endAngle: .degrees(-38), clockwise: true)
            context.stroke(curve, with: .color(.coral), style: StrokeStyle(lineWidth: 3.6, lineCap: .round))
            context.fill(Path(roundedRect: CGRect(x: 14.8, y: 1, width: 2.5, height: 9), cornerRadius: 1.25),
                         with: .color(.moonlight))
        }
        .accessibilityHidden(true)
    }
}

/// All positions use a 220 × 136 chart. Only the satellite depends on time.
struct OrbitArt: View {
    enum Phase {
        case ready, focus, due, rest

        var colors: [Color] {
            switch self {
            case .ready: [.moonlight, Color(red: 0.57, green: 0.73, blue: 1), .indigo]
            case .focus: [Color(red: 1, green: 0.79, blue: 0.53), .coral, Color(red: 0.86, green: 0.21, blue: 0.28)]
            case .due: [.moonlight, Color(red: 1, green: 0.74, blue: 0.26), .coral]
            case .rest: [.moonlight, Color(red: 0.41, green: 0.86, blue: 0.79), Color(red: 0.04, green: 0.49, blue: 0.64)]
            }
        }
    }

    let phase: Phase
    let elapsed: Double
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Canvas { context, size in
            let scale = min(size.width / 220, size.height / 136)
            context.translateBy(x: size.width - 220 * scale, y: (size.height - 136 * scale) / 2)
            context.scaleBy(x: scale, y: scale)
            drawStars(in: &context)
            context.translateBy(x: 117, y: 68)
            context.rotate(by: .degrees(-23))
            let orbit = CGRect(x: -90, y: -22, width: 180, height: 44)
            let orbitInk = GraphicsContext.Shading.color(.moonlight)
            context.stroke(Path(ellipseIn: orbit), with: .color(.moonlight.opacity(0.65)), lineWidth: 1)
            context.stroke(Path(ellipseIn: orbit.insetBy(dx: -12, dy: -6)),
                           with: .color(.white.opacity(0.38)), style: StrokeStyle(lineWidth: 0.8, dash: [1, 4]))

            // Start at the left tip and travel clockwise behind the planet, then in front.
            let angle = .pi + (reduceMotion ? 0 : elapsed) * 2 * .pi
            let satellite = CGPoint(x: 90 * cos(angle), y: 22 * sin(angle))
            if satellite.y < 0 { drawSatellite(at: satellite, in: &context) }
            drawPlanet(in: &context)
            context.drawLayer { front in
                front.clip(to: Path(CGRect(x: -100, y: 0, width: 200, height: 40)))
                front.stroke(Path(ellipseIn: orbit.offsetBy(dx: 0, dy: 2)), with: .color(.midnight.opacity(0.25)), lineWidth: 2)
                front.stroke(Path(ellipseIn: orbit), with: orbitInk, lineWidth: 1.8)
                front.stroke(Path(ellipseIn: orbit.insetBy(dx: 6, dy: 3)), with: .color(.moonlight.opacity(0.75)), lineWidth: 0.6)
            }
            if satellite.y >= 0 { drawSatellite(at: satellite, in: &context) }
        }
        .accessibilityHidden(true)
        .allowsHitTesting(false)
    }

    private func drawSatellite(at point: CGPoint, in context: inout GraphicsContext) {
        let moon = Path(ellipseIn: CGRect(x: point.x - 5, y: point.y - 5, width: 10, height: 10))
        context.stroke(moon, with: .color(.midnight), lineWidth: 3)
        context.fill(moon, with: .color(.moonlight))
    }

    private func drawPlanet(in context: inout GraphicsContext) {
        context.drawLayer { planet in
            let disk = Path(ellipseIn: CGRect(x: -46, y: -46, width: 92, height: 92))
            planet.clip(to: disk)
            planet.fill(disk, with: .linearGradient(Gradient(colors: phase.colors),
                        startPoint: CGPoint(x: -20, y: -44), endPoint: CGPoint(x: 19, y: 44)))
            // Curved latitude bands follow the same tilt as the rings.
            for (y, width, opacity) in [(-40.0, 4.0, 0.3), (-33, 1.5, 0.45), (-25, 7, 0.2),
                                        (-19, 1, 0.36), (-4, 3, 0.18), (4, 8, 0.13), (21, 1.5, 0.3), (28, 5, 0.18)] {
                var band = Path()
                band.move(to: CGPoint(x: -48, y: y))
                band.addQuadCurve(to: CGPoint(x: 48, y: y), control: CGPoint(x: -4, y: y + 21))
                planet.stroke(band, with: .color(.moonlight.opacity(opacity)), lineWidth: width)
            }
            let light = Path(ellipseIn: CGRect(x: -59, y: -54, width: 96, height: 96))
            planet.fill(disk.subtracting(light), with: .color(.midnight.opacity(0.16)))
        }
    }

    private func drawStars(in context: inout GraphicsContext) {
        let stars: [(CGFloat, CGFloat, CGFloat)] = [
            (11, 24, 1), (48, 44, 1.6), (77, 16, 1), (120, 9, 0.8), (166, 26, 1.2),
            (196, 11, 1), (209, 48, 0.9), (180, 76, 1), (199, 115, 1.3), (162, 120, 1),
            (107, 126, 1.3), (62, 114, 0.9), (14, 90, 0.9), (22, 122, 1.4), (49, 63, 0.7)
        ]
        for (x, y, r) in stars {
            context.fill(Path(ellipseIn: CGRect(x: x - r, y: y - r, width: 2*r, height: 2*r)),
                         with: .color(.white.opacity(r > 1 ? 0.85 : 0.5)))
        }
        for (x, y, r) in [(36.0, 20.0, 5.0), (174, 94, 6), (72, 123, 3), (207, 71, 3)] {
            var star = Path()
            star.move(to: CGPoint(x: x, y: y - r))
            for (dx, dy) in [(0.76, 0.0), (0, 1), (-0.76, 0), (0, -1)] {
                star.addQuadCurve(to: CGPoint(x: x + dx*r, y: y + dy*r), control: CGPoint(x: x, y: y))
            }
            context.fill(star, with: .color(.moonlight))
        }
    }
}

struct MoodFace: View {
    let state: FocusState
    let selected: Bool
    @Environment(\.colorScheme) private var scheme
    @Environment(\.colorSchemeContrast) private var contrast

    var body: some View {
        Canvas { context, size in
            context.scaleBy(x: size.width / 32, y: size.height / 32)
            let disk = Path(ellipseIn: CGRect(x: 1, y: 1, width: 30, height: 30))
            let ink = Color.midnight
            let fill = scheme == .dark ? Color(red: 0.72, green: 0.78, blue: 0.88)
                                       : Color(red: 0.89, green: 0.91, blue: 0.96)
            context.fill(disk, with: .color(selected ? .coral : fill))
            if contrast == .increased {
                context.stroke(disk, with: .color(.primary), lineWidth: 1.5)
            }
            func line(_ a: CGPoint, _ b: CGPoint, via c: CGPoint? = nil) -> Path {
                var path = Path()
                path.move(to: a)
                if let c { path.addQuadCurve(to: b, control: c) } else { path.addLine(to: b) }
                return path
            }
            var expression = Path()
            for x: CGFloat in [10.5, 21.5] {
                let left = CGPoint(x: x - 2.2, y: 14)
                let right = CGPoint(x: x + 2.2, y: 14)
                switch state {
                case .stiff:
                    expression.move(to: CGPoint(x: x, y: 12))
                    expression.addLine(to: CGPoint(x: x, y: 15))
                case .tired:
                    expression.addPath(line(left, right, via: CGPoint(x: x, y: 17)))
                case .scattered:
                    expression.addEllipse(in: CGRect(x: x - 2, y: (x < 16 ? 12 : 10), width: 4, height: 4))
                case .anxious:
                    expression.addPath(line(left, right, via: CGPoint(x: x, y: 11)))
                case .fine:
                    expression.addPath(line(left, right, via: CGPoint(x: x, y: 10)))
                }
            }
            switch state {
            case .stiff:
                expression.addRoundedRect(in: CGRect(x: 11, y: 19, width: 10, height: 3), cornerSize: CGSize(width: 1.5, height: 1.5))
            case .tired:
                expression.addEllipse(in: CGRect(x: 14.5, y: 20, width: 3, height: 3.5))
            case .scattered:
                expression.addPath(line(CGPoint(x: 13, y: 21), CGPoint(x: 19, y: 19)))
            case .anxious:
                expression.move(to: CGPoint(x: 10, y: 22))
                expression.addCurve(to: CGPoint(x: 22, y: 21), control1: CGPoint(x: 14, y: 13), control2: CGPoint(x: 17, y: 27))
            case .fine:
                expression.addPath(line(CGPoint(x: 10.5, y: 19), CGPoint(x: 21.5, y: 19), via: CGPoint(x: 16, y: 26)))
            }
            context.stroke(expression, with: .color(ink), style: StrokeStyle(lineWidth: 1.9, lineCap: .round))
        }
        .accessibilityHidden(true)
    }
}
