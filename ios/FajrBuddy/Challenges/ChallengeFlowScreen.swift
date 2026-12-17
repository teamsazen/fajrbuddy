import FajrBuddyCore
import SwiftUI

/// The challenges, one after another, full screen. After the alarm there's no way out but
/// through them; practice can be closed.
struct ChallengeFlowScreen: View {
    @Environment(AppModel.self) private var model
    let session: WakeSession
    @State private var index: Int
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// Challenges slide in from the side, or fade with Reduce Motion on.
    private var stepTransition: AnyTransition {
        reduceMotion ? .opacity : .asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)).combined(with: .opacity)
    }

    init(session: WakeSession) {
        self.session = session
        _index = State(initialValue: session.firstStep)
    }

    var body: some View {
        NavigationStack {
            VStack {
                if index < session.kinds.count {
                    let kind = session.kinds[index]
                    ChallengeProgress(kind: kind, index: index, count: session.kinds.count)
                    ChallengeView(kind: kind, difficulty: session.difficulty, onComplete: next)
                        .id(index)
                        .transition(stepTransition)
                } else {
                    WakeDoneView(mode: session.mode, done: model.closeWakeSession)
                        .transition(.opacity)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(Theme.page)
            .toolbar {
                if session.mode == .practice {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Close", systemImage: "xmark", action: model.closeWakeSession)
                    }
                }
            }
        }
        .interactiveDismissDisabled()
        .sensoryFeedback(.success, trigger: index)
    }

    private func next() {
        withAnimation(.spring(duration: 0.5, bounce: 0.2)) {
            index += 1
        }
        if index == session.kinds.count {
            model.challengesDone(session)
        }
    }
}
