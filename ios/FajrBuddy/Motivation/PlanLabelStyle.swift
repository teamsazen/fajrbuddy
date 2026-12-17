import SwiftUI

/// The habits' labels: a tinted icon in a fixed column so the lines align.
struct PlanLabelStyle: LabelStyle {
    @ScaledMetric(relativeTo: .body) private var iconWidth = 28.0

    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .firstTextBaseline) {
            configuration.icon
                .foregroundStyle(.tint)
                .frame(width: iconWidth)
            configuration.title
        }
    }
}
