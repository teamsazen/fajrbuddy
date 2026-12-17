import SwiftUI

/// The streak on Home: the flame, the best so far, and the last seven mornings.
struct StreakCard: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        NavigationLink(value: Route.streak) {
            VStack(alignment: .leading, spacing: Theme.cardSpacing) {
                HStack(alignment: .firstTextBaseline) {
                    StreakFlame(streak: model.currentStreak)
                    Text("day streak")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Label {
                        Text("Best \(model.longestStreak)")
                    } icon: {
                        Image(systemName: "trophy.fill")
                            .foregroundStyle(.orange)
                    }
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.footnote.bold())
                        .foregroundStyle(.tertiary)
                        .accessibilityHidden(true)
                }
                WeekStrip(log: model.fajrLog, today: model.todayDate)
            }
            .card()
        }
        .buttonStyle(.plain)
    }
}
