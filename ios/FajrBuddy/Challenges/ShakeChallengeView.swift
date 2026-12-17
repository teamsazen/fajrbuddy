import SwiftUI

/// Shake the iPhone hard, again and again.
struct ShakeChallengeView: View {
    let goal: Int
    let onComplete: () -> Void
    @State private var counter = ShakeCounter()

    var body: some View {
        VStack(spacing: Theme.cardSpacing) {
            if counter.isUnavailable {
                ContentUnavailableView("Shaking can’t be counted", systemImage: "iphone.gen3.radiowaves.left.and.right", description: Text("Tap Skip to go on."))
                Button("Skip", action: onComplete)
                    .buttonStyle(.bordered)
            } else {
                Text("Hold your iPhone tight and shake it.")
                    .foregroundStyle(.secondary)
                GoalRing(count: counter.shakes, goal: goal, unit: "shakes")
            }
        }
        .frame(maxWidth: .infinity)
        .onAppear(perform: counter.start)
        .onDisappear(perform: counter.stop)
        .sensoryFeedback(.impact(weight: .light), trigger: counter.shakes)
        .onChange(of: counter.shakes) { _, shakes in
            if shakes >= goal { onComplete() }
        }
    }
}
