import FajrBuddyCore
import FoundationModels

/// Makes quiz questions with Apple Intelligence's free on-device model when it's on,
/// and otherwise picks from FajrBuddy's own checked questions.
@MainActor
final class QuizMaker {
    private var asked: Set<String> = []
    private let session = LanguageModelSession(instructions: """
        You write one multiple-choice question for someone who has just woken up. \
        Keep it short and easy, about general knowledge, numbers or everyday facts. \
        Exactly one choice must be correct. Never ask about religious rulings.
        """)

    var usesAppleIntelligence: Bool { SystemLanguageModel.default.availability == .available }

    func next() async -> QuizQuestion {
        var generator = SystemRandomNumberGenerator()
        if usesAppleIntelligence, let made = await generated(), !asked.contains(made.question) {
            asked.insert(made.question)
            return made.shuffled(using: &generator)
        }
        let fresh = QuizQuestion.bank.filter { !asked.contains($0.question) }
        let question = (fresh.randomElement(using: &generator) ?? QuizQuestion.bank[0])
        asked.insert(question.question)
        return question.shuffled(using: &generator)
    }

    private func generated() async -> QuizQuestion? {
        let topics = ["science", "geography", "the human body", "animals", "simple arithmetic", "the calendar", "space", "plants"]
        let prompt = "Write a question about \(topics.randomElement() ?? "science")."
        guard let response = try? await session.respond(to: prompt, generating: GeneratedQuiz.self) else { return nil }
        let quiz = QuizQuestion(question: response.content.question, choices: response.content.choices, correctIndex: response.content.correctIndex)
        return quiz.isValid ? quiz : nil
    }
}
