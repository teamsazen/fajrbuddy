import SwiftUI

/// One of the morning's times, with its name above.
struct MorningFigure: View {
    let title: LocalizedStringResource
    let systemImage: String
    let time: Date

    var body: some View {
        VStack(alignment: .leading) {
            Label {
                Text(title)
            } icon: {
                Image(systemName: systemImage)
                    .foregroundStyle(.tint)
            }
            .font(.footnote)
            .foregroundStyle(.secondary)
            Text(time, format: .dateTime.hour().minute())
                .font(Theme.figureFont)
                .monospacedDigit()
        }
        .accessibilityElement(children: .combine)
    }
}
