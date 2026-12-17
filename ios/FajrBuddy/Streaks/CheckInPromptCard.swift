import SwiftUI

/// On Home once Fajr has come in with no answer yet: the question, answered right here.
struct CheckInPromptCard: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label {
                Text("Did you pray Fajr this morning?")
            } icon: {
                Image(systemName: "sun.horizon.fill")
                    .symbolRenderingMode(.multicolor)
                    .symbolEffect(.breathe)
            }
            .font(.headline)
            HStack {
                Button(action: prayed) {
                    Label("Yes", systemImage: "checkmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                Button(action: missed) {
                    Label("No", systemImage: "xmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
            .controlSize(.large)
        }
        .card()
    }

    private func prayed() {
        model.checkIn = CheckIn(day: model.todayDate, answer: true)
    }

    private func missed() {
        model.checkIn = CheckIn(day: model.todayDate, answer: false)
    }
}
