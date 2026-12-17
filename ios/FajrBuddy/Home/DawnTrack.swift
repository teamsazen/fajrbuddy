import FajrBuddyCore
import SwiftUI

/// The morning as a line, from the earliest the alarm may ring to sunrise,
/// with Fajr marked and a dot where the alarm sits.
struct DawnTrack: View {
    let window: FajrWindow
    let alarm: Date
    let isOn: Bool

    var body: some View {
        Canvas { context, size in
            let mid = size.height / 2
            let span = window.latest.timeIntervalSince(window.earliest)
            func x(_ date: Date) -> Double {
                guard span > 0 else { return 0 }
                return size.width * min(max(date.timeIntervalSince(window.earliest) / span, 0), 1)
            }

            var line = Path()
            line.move(to: CGPoint(x: 0, y: mid))
            line.addLine(to: CGPoint(x: size.width, y: mid))
            context.stroke(line, with: .style(.quaternary), style: StrokeStyle(lineWidth: 4, lineCap: .round))

            var lit = Path()
            lit.move(to: CGPoint(x: 0, y: mid))
            lit.addLine(to: CGPoint(x: x(alarm), y: mid))
            context.stroke(lit, with: .style(isOn ? AnyShapeStyle(.tint) : AnyShapeStyle(.tertiary)), style: StrokeStyle(lineWidth: 4, lineCap: .round))

            let fajrX = x(window.fajr)
            context.fill(Path(CGRect(x: fajrX - 1, y: mid - 7, width: 2, height: 14)), with: .style(.secondary))

            let dot = CGRect(x: x(alarm) - 7, y: mid - 7, width: 14, height: 14)
            context.fill(Path(ellipseIn: dot), with: .style(isOn ? AnyShapeStyle(.tint) : AnyShapeStyle(.tertiary)))
            context.stroke(Path(ellipseIn: dot), with: .color(Theme.cardFill), lineWidth: 3)
        }
        .frame(height: 16)
        .accessibilityElement()
        .accessibilityLabel("Alarm between Fajr and sunrise")
    }
}
