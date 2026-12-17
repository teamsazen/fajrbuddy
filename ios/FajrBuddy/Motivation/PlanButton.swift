import SwiftUI

/// A step the app can take right away; it turns into a tick once taken.
struct PlanButton: View {
    let title: LocalizedStringResource
    let doneTitle: LocalizedStringResource
    let systemImage: String
    let isDone: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label {
                Text(isDone ? doneTitle : title)
                    .contentTransition(.opacity)
            } icon: {
                Image(systemName: isDone ? "checkmark.circle.fill" : systemImage)
                    .contentTransition(.symbolEffect(.replace))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .buttonStyle(.bordered)
        .tint(isDone ? .green : .accentColor)
        .disabled(isDone)
    }
}
