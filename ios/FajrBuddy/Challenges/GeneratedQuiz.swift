import FoundationModels

/// What Apple's on-device model is asked to write.
@Generable
struct GeneratedQuiz {
    @Guide(description: "A short, simple general-knowledge question with one clearly correct answer")
    var question: String

    @Guide(description: "Four short answer choices, all different", .count(4))
    var choices: [String]

    @Guide(description: "The position of the correct choice, from 0 to 3", .range(0...3))
    var correctIndex: Int
}
