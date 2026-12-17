import FajrBuddyCore
import SwiftUI

/// Answer questions right; a wrong answer brings another question.
struct QuizChallengeView: View {
    let goal: Int
    let onComplete: () -> Void

    @State private var maker = QuizMaker()
    @State private var question: QuizQuestion?
    @State private var correct = 0
    @State private var wrongAnswers = 0
    @State private var picked: Int?

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.cardSpacing) {
            Text("Question \(correct + 1) of \(goal)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            if let question {
                Text(question.question)
                    .font(.title2.bold())
                ForEach(question.choices.indices, id: \.self) { index in
                    Button {
                        answer(index, to: question)
                    } label: {
                        QuizChoiceLabel(text: question.choices[index], state: choiceState(index, in: question))
                    }
                    .buttonStyle(.plain)
                    .disabled(picked != nil)
                }
            } else {
                ProgressView(maker.usesAppleIntelligence ? "Apple Intelligence is writing a question…" : "Finding a question…")
                    .frame(maxWidth: .infinity)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .task { await loadQuestion() }
        .sensoryFeedback(.error, trigger: wrongAnswers)
    }

    private func choiceState(_ index: Int, in question: QuizQuestion) -> QuizChoiceLabel.State {
        guard let picked else { return .plain }
        if index == question.correctIndex { return .right }
        return index == picked ? .wrong : .plain
    }

    private func answer(_ index: Int, to question: QuizQuestion) {
        picked = index
        if index == question.correctIndex {
            correct += 1
        } else {
            wrongAnswers += 1
        }
        Task {
            // Long enough to see which answer was right.
            try? await Task.sleep(for: .seconds(1.2))
            if correct >= goal {
                onComplete()
            } else {
                await loadQuestion()
            }
        }
    }

    private func loadQuestion() async {
        question = nil
        picked = nil
        question = await maker.next()
    }
}
