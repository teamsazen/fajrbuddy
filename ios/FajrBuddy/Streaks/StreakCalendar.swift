import FajrBuddyCore
import SwiftUI

/// The last five weeks, Monday first, a dot per morning. Tapping a morning up to
/// today lets you mark it prayed or missed, or clear it.
struct StreakCalendar: View {
    @Environment(AppModel.self) private var model

    static let weeks = 5
    private let columns = Array(repeating: GridItem(.flexible()), count: 7)

    /// From the Monday five weeks back to this week's Sunday.
    private var days: [LocalDate] {
        let today = model.todayDate
        let monday = today.minusDays(today.dayOfWeek - 1).minusDays((Self.weeks - 1) * 7)
        return (0..<(Self.weeks * 7)).map { monday.plusDays($0) }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Last \(Self.weeks) weeks")
                .font(.headline)
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(["M", "T", "W", "T", "F", "S", "S"].indices, id: \.self) { index in
                    Text(verbatim: ["M", "T", "W", "T", "F", "S", "S"][index])
                        .font(.footnote.bold())
                        .foregroundStyle(.secondary)
                }
                ForEach(days, id: \.self) { day in
                    if day > model.todayDate {
                        Color.clear.frame(height: 1)
                    } else {
                        Menu {
                            DayMenu(day: day)
                        } label: {
                            DayMark(status: model.fajrLog.status(on: day), isToday: day == model.todayDate)
                        }
                        .accessibilityLabel(Text(verbatim: day.description))
                    }
                }
            }
            Text("Tap a day to change it.")
                .font(.footnote)
                .foregroundStyle(.tertiary)
        }
        .card()
    }
}
