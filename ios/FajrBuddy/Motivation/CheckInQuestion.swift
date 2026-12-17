import FajrBuddyCore
import SwiftUI

/// The question itself, with its two answers.
struct CheckInQuestion: View {
    @Environment(\.calendar) private var calendar
    let day: LocalDate
    let answer: (Bool) -> Void

    var body: some View {
        VStack(spacing: Theme.cardSpacing) {
            Spacer()
            Image(systemName: "sun.horizon.fill")
                .font(.system(.largeTitle).scaled(by: 2.2))
                .symbolRenderingMode(.multicolor)
                .symbolEffect(.breathe)
                .accessibilityHidden(true)
                .reveal()
            VStack(spacing: 8) {
                Text("Did you pray Fajr?")
                    .font(.largeTitle.bold())
                Text(verbatim: "کیا آپ نے فجر کی نماز پڑھی؟")
                    .font(Theme.urduFont)
                    .foregroundStyle(.secondary)
                    .environment(\.layoutDirection, .rightToLeft)
                if let date = calendar.date(from: DateComponents(year: day.year, month: day.month, day: day.day)) {
                    Text(date, format: .dateTime.weekday(.wide).day().month(.wide))
                        .font(.subheadline)
                        .foregroundStyle(.tertiary)
                }
            }
            .multilineTextAlignment(.center)
            .reveal(delay: 0.2)
            Spacer()
            VStack {
                Button(action: prayed) {
                    Label("Yes, Alhamdulillah", systemImage: "checkmark.circle.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                Button(action: missed) {
                    Label("No, I missed it", systemImage: "moon.zzz.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
            .controlSize(.large)
            .reveal(delay: 0.4)
        }
        .padding()
    }

    private func prayed() {
        answer(true)
    }

    private func missed() {
        answer(false)
    }
}
