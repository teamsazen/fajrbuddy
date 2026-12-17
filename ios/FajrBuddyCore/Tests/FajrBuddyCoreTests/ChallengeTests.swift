import Testing
@testable import FajrBuddyCore

struct ChallengeTests {
    @Test func storedChallengesRoundTrip() {
        let kinds: [ChallengeKind] = [.quiz, .math, .steps]
        // Stored in any order, read back in the app's order.
        #expect(ChallengeKind.decode(ChallengeKind.encode(kinds)) == [.math, .steps, .quiz])
        #expect(ChallengeKind.decode(nil) == [.math])
        #expect(ChallengeKind.decode("") == [])
        #expect(ChallengeKind.decode("math,unknown") == [.math])
    }

    @Test(arguments: Difficulty.allCases)
    func mathAnswersAreRightAndNeverNegative(difficulty: Difficulty) {
        var generator = SystemRandomNumberGenerator()
        for _ in 0..<500 {
            let problem = MathProblem.random(difficulty, using: &generator)
            #expect(problem.answer >= 0)
            switch problem.operation {
            case .add: #expect(problem.answer == problem.left + problem.right)
            case .subtract: #expect(problem.answer == problem.left - problem.right)
            case .multiply: #expect(problem.answer == problem.left * problem.right)
            }
        }
    }

    @Test func memoryPatternNeverRepeatsATileTwiceInARow() {
        var generator = SystemRandomNumberGenerator()
        for _ in 0..<200 {
            let pattern = MemoryPattern.random(length: 7, using: &generator)
            #expect(pattern.sequence.count == 7)
            #expect(zip(pattern.sequence, pattern.sequence.dropFirst()).allSatisfy { $0 != $1 })
            #expect(pattern.sequence.allSatisfy { (0..<MemoryPattern.gridSize).contains($0) })
        }
    }

    @Test func memoryPatternChecksTaps() {
        let pattern = MemoryPattern(sequence: [1, 4, 7])
        #expect(pattern.isOnTrack([1, 4]))
        #expect(!pattern.isOnTrack([1, 5]))
        #expect(!pattern.isComplete([1, 4]))
        #expect(pattern.isComplete([1, 4, 7]))
    }

    @Test func quizBankIsValidAndShuffleKeepsTheAnswer() {
        var generator = SystemRandomNumberGenerator()
        for question in QuizQuestion.bank {
            #expect(question.isValid)
            let shuffled = question.shuffled(using: &generator)
            #expect(shuffled.choices[shuffled.correctIndex] == question.choices[question.correctIndex])
        }
        #expect(!QuizQuestion(question: "Q", choices: ["A", "A"], correctIndex: 0).isValid)
        #expect(!QuizQuestion(question: "Q", choices: ["A", "B"], correctIndex: 2).isValid)
    }

    @Test func typingIgnoresCaseAndSpacing() {
        #expect(TypingPhrase.matches("  prayer IS better   than sleep ", "Prayer is better than sleep"))
        #expect(!TypingPhrase.matches("Prayer is better than", "Prayer is better than sleep"))
    }

    @Test func photoCheckWantsAWuduSpot() {
        #expect(PhotoCheck.isWuduSpot([("sink", 0.6)]))
        #expect(PhotoCheck.isWuduSpot([("structure", 0.9), ("bathroom_room", 0.3)]))
        #expect(!PhotoCheck.isWuduSpot([("sink", 0.05)]))
        #expect(!PhotoCheck.isWuduSpot([("bed", 0.9), ("pillow", 0.8)]))
    }
}
