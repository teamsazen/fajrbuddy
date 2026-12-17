import SwiftUI

/// Asks before clearing everything. The button to clear only appears after a few
/// seconds, so it can't be tapped by mistake.
struct ClearDataSheet: View {
    static let wait = 5

    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var secondsLeft = Self.wait
    @State private var didClear = false

    var body: some View {
        NavigationStack {
            VStack(spacing: Theme.cardSpacing) {
                Image(systemName: "trash.circle.fill")
                    .font(.system(.largeTitle).scaled(by: 1.8))
                    .foregroundStyle(.red)
                    .symbolRenderingMode(.hierarchical)
                    .accessibilityHidden(true)

                Text("Clear all data?")
                    .font(.title2.bold())

                VStack(alignment: .leading, spacing: 10) {
                    Label("Your streak and every Fajr you’ve marked", systemImage: "flame")
                    Label("Your alarm time, sound, challenges and calculation method", systemImage: "alarm")
                    Label("The Alarm Log", systemImage: "list.bullet.clipboard")
                }
                .labelStyle(PlanLabelStyle())
                .frame(maxWidth: .infinity, alignment: .leading)
                .card()

                Text("This also clears them from iCloud, so they won’t come back on your other devices. It can’t be undone. Your location stays.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)

                Spacer(minLength: 0)

                Group {
                    if secondsLeft > 0 {
                        Text("You can clear in \(secondsLeft)…")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                            .contentTransition(.numericText(countsDown: true))
                            .frame(maxWidth: .infinity, minHeight: 50)
                    } else {
                        Button("Clear All Data", systemImage: "trash", role: .destructive, action: clear)
                            .buttonStyle(.borderedProminent)
                            .tint(.red)
                            .controlSize(.large)
                            .accessibilityIdentifier("confirmClear")
                            .frame(maxWidth: .infinity)
                            .transition(.scale(scale: 0.8).combined(with: .opacity))
                    }
                }
                .animation(.spring(duration: 0.4), value: secondsLeft)
            }
            .padding()
            .background(Theme.page)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark", action: cancel)
                }
            }
        }
        .presentationDetents([.large])
        .task(countDown)
        .sensoryFeedback(.warning, trigger: secondsLeft == 0)
        .sensoryFeedback(.success, trigger: didClear)
    }

    private func countDown() async {
        while secondsLeft > 0 {
            try? await Task.sleep(for: .seconds(1))
            secondsLeft -= 1
        }
    }

    private func cancel() {
        dismiss()
    }

    private func clear() {
        model.clearData()
        didClear = true
        dismiss()
    }
}
