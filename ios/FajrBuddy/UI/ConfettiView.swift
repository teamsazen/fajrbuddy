import SwiftUI

/// A burst of confetti that falls and fades over a few seconds. Nothing with Reduce Motion on.
struct ConfettiView: View {
    private struct Piece {
        let x: Double
        let speedX: Double
        let speedY: Double
        let spin: Double
        let size: Double
        let color: Color
    }

    static let duration = 3.5
    private static let colors: [Color] = [.accentColor, .yellow, .green, .orange, .mint, .pink]

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var start = Date.now
    @State private var pieces: [Piece] = (0..<90).map { _ in
        Piece(
            x: .random(in: 0.2...0.8),
            speedX: .random(in: -220...220),
            speedY: .random(in: -900 ... -450),
            spin: .random(in: -8...8),
            size: .random(in: 6...11),
            color: colors.randomElement() ?? .accentColor
        )
    }

    var body: some View {
        if !reduceMotion {
            TimelineView(.animation) { timeline in
                Canvas { context, size in
                    let t = timeline.date.timeIntervalSince(start)
                    guard t < Self.duration else { return }
                    for piece in pieces {
                        let x = size.width * piece.x + piece.speedX * t
                        let y = size.height * 0.35 + piece.speedY * t + 0.5 * 1400 * t * t
                        var copy = context
                        copy.opacity = max(0, 1 - t / Self.duration)
                        copy.translateBy(x: x, y: y)
                        copy.rotate(by: .radians(piece.spin * t))
                        copy.fill(Path(roundedRect: CGRect(x: -piece.size / 2, y: -piece.size / 4, width: piece.size, height: piece.size / 2), cornerRadius: 1.5), with: .color(piece.color))
                    }
                }
            }
            .allowsHitTesting(false)
            .accessibilityHidden(true)
        }
    }
}
