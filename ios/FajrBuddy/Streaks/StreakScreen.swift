import FajrBuddyCore
import SwiftUI

/// The streak in full: the flame, the numbers, and the last weeks day by day.
/// Any past morning can be corrected from its menu.
struct StreakScreen: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.cardSpacing) {
                VStack(spacing: 4) {
                    StreakFlame(streak: model.currentStreak, size: 2.4)
                    Text("day streak")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical)
                .reveal()

                StreakStats()
                    .reveal(delay: 0.15)

                StreakCalendar()
                    .reveal(delay: 0.3)
            }
            .padding()
        }
        .background(Theme.page)
        .navigationTitle("Fajr Streak")
        .navigationBarTitleDisplayMode(.inline)
    }
}
