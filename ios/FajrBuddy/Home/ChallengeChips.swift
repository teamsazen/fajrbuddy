import FajrBuddyCore
import SwiftUI

/// The picked challenges as small tinted chips, wrapping onto more lines as needed.
struct ChallengeChips: View {
    let kinds: [ChallengeKind]

    var body: some View {
        FlowLayout {
            ForEach(kinds) { kind in
                Label {
                    Text(kind.title)
                } icon: {
                    Image(systemName: kind.systemImage)
                }
                .font(.subheadline)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(.tint.quinary, in: .capsule)
                .foregroundStyle(.tint)
            }
        }
    }
}
