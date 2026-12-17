import FajrBuddyCore
import SwiftUI

/// The last seven mornings, oldest first, each with its weekday's letter.
struct WeekStrip: View {
    let log: FajrLog
    let today: LocalDate
    @Environment(\.calendar) private var calendar

    var body: some View {
        HStack {
            ForEach((0..<7).reversed(), id: \.self) { back in
                let day = today.minusDays(back)
                VStack(spacing: 6) {
                    DayMark(status: log.status(on: day), isToday: back == 0)
                    if let date = calendar.date(from: DateComponents(year: day.year, month: day.month, day: day.day)) {
                        Text(date, format: .dateTime.weekday(.narrow))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}
