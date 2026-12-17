import FajrBuddyCore
import Foundation

/// A run through the challenges.
struct WakeSession: Identifiable {
    enum Mode {
        /// After the morning's Fajr alarm: it counts, and there's no way out.
        case alarm
        /// After Test Alarm: like the real one, but it doesn't count as the morning's.
        case test
        /// From Settings, to try the challenges: it can be closed.
        case practice
    }

    let id = UUID()
    let kinds: [ChallengeKind]
    let difficulty: Difficulty
    let mode: Mode
    /// Where the challenges start; at the end, it opens straight on the InshaAllah screen.
    var firstStep = 0
}
