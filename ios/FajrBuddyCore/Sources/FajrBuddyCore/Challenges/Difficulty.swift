/// How hard every challenge is.
public enum Difficulty: String, CaseIterable, Identifiable, Sendable {
    case easy
    case normal
    case hard

    public static let standard = Difficulty.normal

    public var id: Self { self }

    /// Sums to solve.
    public var mathProblems: Int {
        switch self {
        case .easy: 2
        case .normal: 3
        case .hard: 4
        }
    }

    /// Steps to walk.
    public var steps: Int {
        switch self {
        case .easy: 20
        case .normal: 40
        case .hard: 80
        }
    }

    /// Shakes of the phone.
    public var shakes: Int {
        switch self {
        case .easy: 20
        case .normal: 40
        case .hard: 70
        }
    }

    /// Tiles to remember.
    public var memoryLength: Int {
        switch self {
        case .easy: 4
        case .normal: 5
        case .hard: 7
        }
    }

    /// Quiz questions to answer correctly.
    public var quizQuestions: Int {
        switch self {
        case .easy: 1
        case .normal: 2
        case .hard: 3
        }
    }
}
