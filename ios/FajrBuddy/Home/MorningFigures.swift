import FajrBuddyCore
import SwiftUI

/// Fajr and sunrise under the track, at its two ends.
struct MorningFigures: View {
    let window: FajrWindow

    var body: some View {
        HStack(alignment: .top) {
            MorningFigure(title: "Fajr", systemImage: "moon.stars.fill", time: window.fajr)
            Spacer()
            MorningFigure(title: "Sunrise", systemImage: "sunrise.fill", time: window.sunrise)
                .multilineTextAlignment(.trailing)
        }
    }
}
