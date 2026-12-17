import FajrBuddyCore
import SwiftUI

/// The screen for one challenge.
struct ChallengeView: View {
    let kind: ChallengeKind
    let difficulty: Difficulty
    let onComplete: () -> Void

    var body: some View {
        switch kind {
        case .math: MathChallengeView(difficulty: difficulty, onComplete: onComplete)
        case .steps: StepsChallengeView(goal: difficulty.steps, onComplete: onComplete)
        case .shake: ShakeChallengeView(goal: difficulty.shakes, onComplete: onComplete)
        case .photo: PhotoChallengeView(onComplete: onComplete)
        case .quiz: QuizChallengeView(goal: difficulty.quizQuestions, onComplete: onComplete)
        case .typing: TypingChallengeView(onComplete: onComplete)
        case .memory: MemoryChallengeView(length: difficulty.memoryLength, onComplete: onComplete)
        }
    }
}
