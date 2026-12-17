import SwiftUI

/// Shown when alarms were refused for FajrBuddy, since then nothing can ring.
struct AlarmBlockedCard: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(alignment: .leading) {
            Label {
                Text("FajrBuddy isn’t allowed to set alarms, so the Fajr alarm won’t ring. Turn on Alarms for FajrBuddy in Settings.")
            } icon: {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundStyle(.orange)
            }
            Button("Open Settings", systemImage: "gear", action: openSettings)
                .buttonStyle(.bordered)
        }
        .card()
    }

    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            openURL(url)
        }
    }
}
