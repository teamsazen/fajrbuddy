import SwiftUI

/// One day as a dot: green tick prayed, red cross missed, an outline when not answered.
struct DayMark: View {
    let status: Bool?
    var isToday = false
    @ScaledMetric(relativeTo: .body) private var diameter = 30.0

    var body: some View {
        ZStack {
            switch status {
            case true?:
                Circle().fill(.green)
                Image(systemName: "checkmark").font(.caption.bold()).foregroundStyle(.white)
            case false?:
                Circle().fill(.red.opacity(0.85))
                Image(systemName: "xmark").font(.caption.bold()).foregroundStyle(.white)
            case nil:
                Circle().strokeBorder(.quaternary, lineWidth: 2)
            }
        }
        .frame(width: diameter, height: diameter)
        .overlay {
            if isToday {
                Circle().strokeBorder(.tint, lineWidth: 2).padding(-4)
            }
        }
        .animation(.spring(duration: 0.4, bounce: 0.4), value: status)
        .accessibilityElement()
        .accessibilityLabel(status == true ? "Prayed" : status == false ? "Missed" : "Not answered")
    }
}
