import SwiftUI

/// A count toward a goal, in a filling ring.
struct GoalRing: View {
    let count: Int
    let goal: Int
    let unit: LocalizedStringResource

    var body: some View {
        ZStack {
            Circle()
                .stroke(.quaternary, lineWidth: 14)
            Circle()
                .trim(from: 0, to: goal > 0 ? min(Double(count) / Double(goal), 1) : 0)
                .stroke(.tint, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.default, value: count)
            VStack {
                Text("\(min(count, goal)) / \(goal)")
                    .font(Theme.timeFont)
                    .monospacedDigit()
                    .contentTransition(.numericText())
                    .minimumScaleFactor(0.5)
                Text(unit)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .frame(maxWidth: 280)
        .accessibilityElement(children: .combine)
    }
}
