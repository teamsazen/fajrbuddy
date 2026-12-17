import SwiftUI

/// "Tomorrow · At Fajr time", or "Off" when the alarm is switched off.
struct AlarmSubtitle: View {
    let isToday: Bool
    let offsetMinutes: Int
    let isOn: Bool

    var body: some View {
        HStack {
            if isOn {
                Text(isToday ? "Today" : "Tomorrow")
                    .bold()
                Text(verbatim: "·")
                OffsetText(offsetMinutes: offsetMinutes)
            } else {
                Text("Alarm off")
                    .bold()
            }
        }
        .font(.subheadline)
        .foregroundStyle(.secondary)
    }
}
