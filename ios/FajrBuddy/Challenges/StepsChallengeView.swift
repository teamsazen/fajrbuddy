import SwiftUI

/// Get out of bed and walk.
struct StepsChallengeView: View {
    let goal: Int
    let onComplete: () -> Void
    @State private var counter = StepCounter()

    var body: some View {
        VStack(spacing: Theme.cardSpacing) {
            if counter.isUnavailable {
                ContentUnavailableView("Step counting isn’t available", systemImage: "figure.walk", description: Text("Allow Motion & Fitness for FajrBuddy in Settings, or tap Skip."))
                Button("Skip", action: onComplete)
                    .buttonStyle(.bordered)
            } else {
                Text("Walk around until the ring fills.")
                    .foregroundStyle(.secondary)
                GoalRing(count: counter.steps, goal: goal, unit: "steps")
            }
        }
        .frame(maxWidth: .infinity)
        .onAppear(perform: counter.start)
        .onDisappear(perform: counter.stop)
        .onChange(of: counter.steps) { _, steps in
            if steps >= goal { onComplete() }
        }
    }
}
