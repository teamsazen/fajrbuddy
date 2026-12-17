import SwiftUI

/// First run: FajrBuddy needs a location before it can know when Fajr is.
struct SetupScreen: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        ContentUnavailableView {
            Label {
                Text("Wake up for Fajr")
            } icon: {
                Image(systemName: "sunrise.fill")
                    .symbolRenderingMode(.multicolor)
                    .symbolEffect(.breathe)
            }
        } description: {
            Text("FajrBuddy uses your location to work out Fajr and sunrise every day, and rings an alarm at Fajr. Your location stays on this iPhone.")
        } actions: {
            Button("Use My Location", systemImage: "location.fill", action: locate)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(model.isLocating)
            if model.isLocating {
                ProgressView("Finding you…")
            }
        }
    }

    private func locate() {
        Task { await model.locate() }
    }
}

#Preview {
    SetupScreen()
        .environment(AppModel())
}
