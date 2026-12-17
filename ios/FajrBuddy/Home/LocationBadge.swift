import SwiftUI

/// Where the times are for, just to see; it's changed in Settings.
struct LocationBadge: View {
    let city: String?
    let isLocating: Bool

    var body: some View {
        Label {
            if let city {
                Text(city)
            } else {
                Text("Your location")
            }
        } icon: {
            if isLocating {
                ProgressView()
                    .controlSize(.mini)
            } else {
                Image(systemName: "location.fill")
                    .symbolEffect(.bounce, value: city)
            }
        }
        .font(.subheadline)
        .foregroundStyle(.secondary)
        .lineLimit(1)
    }
}
