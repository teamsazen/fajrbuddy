import SwiftUI

/// A flame with the streak's number, lit while there's a streak, bouncing when it grows.
struct StreakFlame: View {
    let streak: Int
    var size = 1.0

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: streak > 0 ? "flame.fill" : "flame")
                .foregroundStyle(streak > 0 ? AnyShapeStyle(LinearGradient(colors: [.yellow, .orange, .red], startPoint: .top, endPoint: .bottom)) : AnyShapeStyle(.tertiary))
                .symbolEffect(.bounce, value: streak)
                .symbolEffect(.breathe, isActive: streak > 0)
            Text(streak, format: .number)
                .contentTransition(.numericText(value: Double(streak)))
                .monospacedDigit()
        }
        .font(.system(.title, design: .rounded).scaled(by: size).bold())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("^[\(streak) day](inflect: true) streak"))
    }
}
