/// A sum to solve. Harder levels use bigger numbers and multiplication.
public struct MathProblem: Equatable, Sendable {
    public enum Operation: String, Sendable {
        case add = "+"
        case subtract = "−"
        case multiply = "×"
    }

    public let left: Int
    public let right: Int
    public let operation: Operation

    public init(left: Int, right: Int, operation: Operation) {
        self.left = left
        self.right = right
        self.operation = operation
    }

    public var answer: Int {
        switch operation {
        case .add: left + right
        case .subtract: left - right
        case .multiply: left * right
        }
    }

    /// "37 + 48"
    public var text: String { "\(left) \(operation.rawValue) \(right)" }

    public static func random(_ difficulty: Difficulty, using generator: inout some RandomNumberGenerator) -> MathProblem {
        switch difficulty {
        case .easy:
            return MathProblem(left: .random(in: 10...49, using: &generator), right: .random(in: 10...49, using: &generator), operation: .add)
        case .normal:
            let operation: Operation = Bool.random(using: &generator) ? .add : .subtract
            let left = Int.random(in: 40...99, using: &generator)
            // Subtraction never goes below zero, so the answer is easy to type.
            let right = operation == .add ? Int.random(in: 20...99, using: &generator) : Int.random(in: 11...left, using: &generator)
            return MathProblem(left: left, right: right, operation: operation)
        case .hard:
            return MathProblem(left: .random(in: 12...29, using: &generator), right: .random(in: 6...19, using: &generator), operation: .multiply)
        }
    }

    public static func random(_ difficulty: Difficulty) -> MathProblem {
        var generator = SystemRandomNumberGenerator()
        return random(difficulty, using: &generator)
    }
}
