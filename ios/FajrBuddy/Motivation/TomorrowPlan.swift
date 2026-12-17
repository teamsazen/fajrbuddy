import SwiftUI

/// Steps to make tomorrow's Fajr different: two the app can take now, and habits for tonight.
struct TomorrowPlan: View {
    let canRingEarlier: Bool
    let didRingEarlier: Bool
    let ringEarlier: () -> Void
    let canMakeHarder: Bool
    let didMakeHarder: Bool
    let makeHarder: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Make tomorrow different")
                .font(.headline)

            if canRingEarlier {
                PlanButton(title: "Ring 10 minutes earlier", doneTitle: "Rings 10 minutes earlier", systemImage: "alarm", isDone: didRingEarlier, action: ringEarlier)
            }
            if canMakeHarder {
                PlanButton(title: "Make the challenges harder", doneTitle: "Challenges are harder", systemImage: "flame", isDone: didMakeHarder, action: makeHarder)
            }

            Divider()

            Label("Sleep soon after Isha", systemImage: "bed.double.fill")
            Label("Make wudu before you sleep", systemImage: "drop.fill")
            Label("Put your iPhone across the room", systemImage: "iphone.gen3")
            Label("Make a firm intention tonight to wake for Fajr", systemImage: "heart.text.square.fill")
        }
        .labelStyle(PlanLabelStyle())
        .card()
    }
}
