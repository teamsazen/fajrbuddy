import FajrBuddyCore
import SwiftUI

/// Marking one morning prayed or missed, or clearing it.
struct DayMenu: View {
    @Environment(AppModel.self) private var model
    let day: LocalDate

    var body: some View {
        Button("Prayed", systemImage: "checkmark.circle", action: prayed)
        Button("Missed", systemImage: "xmark.circle", action: missed)
        Button("Clear", systemImage: "circle.dashed", role: .destructive, action: clear)
    }

    private func prayed() {
        withAnimation { model.record(true, on: day) }
    }

    private func missed() {
        withAnimation { model.record(false, on: day) }
    }

    private func clear() {
        withAnimation { model.clearRecord(on: day) }
    }
}
