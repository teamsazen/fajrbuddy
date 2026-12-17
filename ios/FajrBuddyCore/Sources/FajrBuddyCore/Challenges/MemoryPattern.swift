/// Tiles on a 3×3 grid lit one after another, to be tapped back in the same order.
public struct MemoryPattern: Equatable, Sendable {
    public static let gridSize = 9

    public let sequence: [Int]

    public init(sequence: [Int]) {
        self.sequence = sequence
    }

    /// No tile lights twice in a row, so every step is visible.
    public static func random(length: Int, using generator: inout some RandomNumberGenerator) -> MemoryPattern {
        var sequence: [Int] = []
        while sequence.count < length {
            let tile = Int.random(in: 0..<gridSize, using: &generator)
            if tile != sequence.last { sequence.append(tile) }
        }
        return MemoryPattern(sequence: sequence)
    }

    public static func random(length: Int) -> MemoryPattern {
        var generator = SystemRandomNumberGenerator()
        return random(length: length, using: &generator)
    }

    /// Whether [taps] so far follow the pattern.
    public func isOnTrack(_ taps: [Int]) -> Bool {
        taps.count <= sequence.count && Array(sequence.prefix(taps.count)) == taps
    }

    public func isComplete(_ taps: [Int]) -> Bool { taps == sequence }
}
