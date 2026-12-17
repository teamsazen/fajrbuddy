import FajrBuddyCore
import SwiftUI

/// Watch tiles light up, then tap them in the same order. A mistake shows a new pattern.
struct MemoryChallengeView: View {
    let length: Int
    let onComplete: () -> Void

    @State private var pattern: MemoryPattern
    @State private var lit: Int?
    @State private var taps: [Int] = []
    @State private var isShowing = true
    @State private var mistakes = 0

    init(length: Int, onComplete: @escaping () -> Void) {
        self.length = length
        self.onComplete = onComplete
        _pattern = State(initialValue: MemoryPattern.random(length: length))
    }

    var body: some View {
        VStack(spacing: Theme.cardSpacing) {
            Text(isShowing ? "Watch the pattern…" : "Now tap it back: \(taps.count) of \(length)")
                .font(.title3)
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())
            MemoryGrid(lit: lit, isEnabled: !isShowing, tap: tap)
                .shake(on: mistakes)
        }
        .frame(maxWidth: .infinity)
        .task(id: mistakes) { await show() }
        .sensoryFeedback(.error, trigger: mistakes)
        .sensoryFeedback(.selection, trigger: taps.count)
    }

    /// Lights each tile in turn.
    private func show() async {
        isShowing = true
        taps = []
        try? await Task.sleep(for: .seconds(0.8))
        for tile in pattern.sequence {
            lit = tile
            try? await Task.sleep(for: .seconds(0.6))
            lit = nil
            try? await Task.sleep(for: .seconds(0.25))
        }
        isShowing = false
    }

    private func tap(_ tile: Int) {
        taps.append(tile)
        if pattern.isComplete(taps) {
            onComplete()
        } else if !pattern.isOnTrack(taps) {
            pattern = MemoryPattern.random(length: length)
            mistakes += 1
        }
    }
}
