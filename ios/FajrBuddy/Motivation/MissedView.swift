import SwiftUI

/// Missed: no shame, but more effort. Pray it now, hope in Allah's mercy, and a
/// real plan so tomorrow is different.
struct MissedView: View {
    @Environment(AppModel.self) private var model
    let done: () -> Void

    @State private var quote = AyatLibrary.shared.missed.randomElement()
    @State private var didRingEarlier = false
    @State private var didMakeHarder = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.cardSpacing) {
                VStack(alignment: .leading, spacing: 6) {
                    Image(systemName: "heart.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.pink)
                        .symbolEffect(.bounce, options: .repeat(2))
                        .accessibilityHidden(true)
                    Text("It isn’t over. Pray it now.")
                        .font(.largeTitle.bold())
                    Text("Missing Fajr hurts, and that feeling is a good sign: it means you care. Get up, make wudu and pray it now as qada.")
                        .foregroundStyle(.secondary)
                }
                .reveal()

                HadithCard(
                    text: "Whoever sleeps through a prayer or forgets it, let him pray it when he remembers it.",
                    source: "Sahih Muslim"
                )
                .reveal(delay: 0.2)

                if let quote {
                    AyahCard(quote: quote)
                        .reveal(delay: 0.4)
                }

                TomorrowPlan(
                    canRingEarlier: model.canRingEarlier || didRingEarlier,
                    didRingEarlier: didRingEarlier,
                    ringEarlier: ringEarlier,
                    canMakeHarder: model.canMakeChallengesHarder || didMakeHarder,
                    didMakeHarder: didMakeHarder,
                    makeHarder: makeHarder
                )
                .reveal(delay: 0.6)

                if model.longestStreak > 0 {
                    Text("Your best is ^[\(model.longestStreak) day](inflect: true) in a row. Tomorrow can be day one of an even longer one, InshaAllah.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .reveal(delay: 0.8)
                }

                Button(action: done) {
                    Text("InshaAllah, tomorrow")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .reveal(delay: 0.9)
            }
            .padding()
        }
        .scrollIndicators(.hidden)
        .sensoryFeedback(.success, trigger: didRingEarlier)
        .sensoryFeedback(.success, trigger: didMakeHarder)
    }

    private func ringEarlier() {
        model.ringEarlier()
        withAnimation { didRingEarlier = true }
    }

    private func makeHarder() {
        model.makeChallengesHarder()
        withAnimation { didMakeHarder = true }
    }
}
