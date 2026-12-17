import SwiftUI

/// What it takes to turn the alarm off; opens the challenge settings.
struct ChallengeSummaryCard: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        NavigationLink(value: Route.challenges) {
            VStack(alignment: .leading) {
                HStack {
                    Text("To turn it off")
                        .font(.headline)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.footnote.bold())
                        .foregroundStyle(.tertiary)
                        .accessibilityHidden(true)
                }
                if model.challenges.isEmpty {
                    Text("No challenge: Stop turns the alarm off.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                } else {
                    ChallengeChips(kinds: model.challenges)
                }
            }
            .card()
        }
        .buttonStyle(.plain)
    }
}
