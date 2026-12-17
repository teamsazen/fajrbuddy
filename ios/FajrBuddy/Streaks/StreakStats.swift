import SwiftUI

/// Longest streak, mornings prayed, and the last 30 days, as tiles.
struct StreakStats: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        Grid(horizontalSpacing: Theme.cardSpacing, verticalSpacing: Theme.cardSpacing) {
            GridRow {
                StatTile(title: "Longest streak", value: model.longestStreak, systemImage: "trophy.fill", tint: .orange)
                StatTile(title: "Fajr prayed", value: model.fajrLog.totalPrayed, systemImage: "checkmark.seal.fill", tint: .green)
            }
            GridRow {
                StatTile(title: "Last 30 days", value: model.fajrLog.prayedCount(lastDays: 30, today: model.todayDate), systemImage: "calendar", tint: .blue)
                StatTile(title: "Missed", value: model.fajrLog.totalMissed, systemImage: "moon.zzz.fill", tint: .indigo)
            }
        }
    }
}
