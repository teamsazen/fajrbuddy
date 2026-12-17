import FajrBuddyCore
import SwiftUI

/// "Challenge 1 of 3", the challenge's name, and a bar.
struct ChallengeProgress: View {
    let kind: ChallengeKind
    let index: Int
    let count: Int

    var body: some View {
        VStack(alignment: .leading) {
            Text("Challenge \(index + 1) of \(count)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Label {
                Text(kind.title)
            } icon: {
                Image(systemName: kind.systemImage)
                    .foregroundStyle(.tint)
                    .symbolEffect(.bounce, value: index)
            }
            .font(.title.bold())
            ProgressView(value: Double(index), total: Double(count))
                .animation(.spring, value: index)
        }
        .padding(.bottom)
    }
}
