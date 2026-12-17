import SwiftUI

/// Says how the alarm sits against Fajr: "At Fajr", "10 minutes after Fajr".
struct OffsetText: View {
    let offsetMinutes: Int

    var body: some View {
        if offsetMinutes == 0 {
            Text("At Fajr time")
        } else if offsetMinutes < 0 {
            Text("^[\(-offsetMinutes) minute](inflect: true) before Fajr")
        } else {
            Text("^[\(offsetMinutes) minute](inflect: true) after Fajr")
        }
    }
}
