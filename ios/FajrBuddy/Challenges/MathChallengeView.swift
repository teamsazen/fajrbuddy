import FajrBuddyCore
import SwiftUI

/// Solve a few sums; a wrong answer gets a new sum.
struct MathChallengeView: View {
    let difficulty: Difficulty
    let onComplete: () -> Void

    @State private var problem: MathProblem
    @State private var solved = 0
    @State private var answer: Int?
    @State private var wrongAnswers = 0
    @FocusState private var isFocused: Bool

    init(difficulty: Difficulty, onComplete: @escaping () -> Void) {
        self.difficulty = difficulty
        self.onComplete = onComplete
        _problem = State(initialValue: MathProblem.random(difficulty))
    }

    var body: some View {
        VStack(spacing: Theme.cardSpacing) {
            Text("Sum \(solved + 1) of \(difficulty.mathProblems)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(verbatim: "\(problem.text) =")
                .font(Theme.timeFont)
                .monospacedDigit()
                .minimumScaleFactor(0.5)
                .lineLimit(1)
            TextField("Answer", value: $answer, format: .number)
                .keyboardType(.numberPad)
                .font(.title.monospacedDigit())
                .multilineTextAlignment(.center)
                .padding()
                .background(Theme.cardFill, in: .rect(cornerRadius: Theme.cardCornerRadius))
                .focused($isFocused)
                .shake(on: wrongAnswers)
            Button("Check", action: check)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(answer == nil)
        }
        .frame(maxWidth: .infinity)
        .onAppear { isFocused = true }
        .sensoryFeedback(.error, trigger: wrongAnswers)
        .sensoryFeedback(.success, trigger: solved)
    }

    private func check() {
        if answer == problem.answer {
            solved += 1
            if solved >= difficulty.mathProblems {
                onComplete()
                return
            }
        } else {
            wrongAnswers += 1
        }
        answer = nil
        problem = MathProblem.random(difficulty)
    }
}
