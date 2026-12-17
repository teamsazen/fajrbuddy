/// A multiple-choice question with one right answer.
public struct QuizQuestion: Equatable, Sendable {
    public let question: String
    public let choices: [String]
    public let correctIndex: Int

    public init(question: String, choices: [String], correctIndex: Int) {
        self.question = question
        self.choices = choices
        self.correctIndex = correctIndex
    }

    /// Usable when it has 2 to 6 different, non-empty choices and the right one is among them.
    public var isValid: Bool {
        !question.isEmpty
            && (2...6).contains(choices.count)
            && choices.indices.contains(correctIndex)
            && Set(choices).count == choices.count
            && choices.allSatisfy { !$0.isEmpty }
    }

    /// The same question with its choices in another order.
    public func shuffled(using generator: inout some RandomNumberGenerator) -> QuizQuestion {
        let order = choices.indices.shuffled(using: &generator)
        return QuizQuestion(
            question: question,
            choices: order.map { choices[$0] },
            correctIndex: order.firstIndex(of: correctIndex) ?? 0
        )
    }

    /// Checked questions, used when the on-device model isn't available on the phone.
    public static let bank: [QuizQuestion] = [
        QuizQuestion(question: "How many surahs are in the Quran?", choices: ["114", "110", "120", "99"], correctIndex: 0),
        QuizQuestion(question: "How many rakahs of fard are in Fajr?", choices: ["2", "3", "4", "1"], correctIndex: 0),
        QuizQuestion(question: "Which surah is called the Opening?", choices: ["Al-Fatihah", "Al-Ikhlas", "Al-Baqarah", "Yasin"], correctIndex: 0),
        QuizQuestion(question: "Which is the longest surah of the Quran?", choices: ["Al-Baqarah", "Al-Imran", "An-Nisa", "Al-Kahf"], correctIndex: 0),
        QuizQuestion(question: "How many daily prayers are fard?", choices: ["5", "3", "4", "6"], correctIndex: 0),
        QuizQuestion(question: "In which month is fasting fard?", choices: ["Ramadan", "Shawwal", "Rajab", "Muharram"], correctIndex: 0),
        QuizQuestion(question: "Which city is the Kaaba in?", choices: ["Makkah", "Madinah", "Jerusalem", "Taif"], correctIndex: 0),
        QuizQuestion(question: "What is added to the Fajr adhan?", choices: ["Prayer is better than sleep", "Come to success", "Allah is the Greatest", "There is no god but Allah"], correctIndex: 0),
        QuizQuestion(question: "How many juz is the Quran divided into?", choices: ["30", "40", "20", "114"], correctIndex: 0),
        QuizQuestion(question: "Which is the shortest surah of the Quran?", choices: ["Al-Kawthar", "Al-Asr", "An-Nas", "Al-Ikhlas"], correctIndex: 0),
        QuizQuestion(question: "What is 15 × 4?", choices: ["60", "45", "75", "54"], correctIndex: 0),
        QuizQuestion(question: "How many days are in a leap year?", choices: ["366", "365", "364", "360"], correctIndex: 0),
        QuizQuestion(question: "Which planet is closest to the Sun?", choices: ["Mercury", "Venus", "Mars", "Earth"], correctIndex: 0),
        QuizQuestion(question: "How many minutes are in 3 hours?", choices: ["180", "120", "160", "200"], correctIndex: 0),
        QuizQuestion(question: "Which is the largest ocean?", choices: ["Pacific", "Atlantic", "Indian", "Arctic"], correctIndex: 0),
    ]
}
