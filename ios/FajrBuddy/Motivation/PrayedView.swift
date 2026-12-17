import SwiftUI

/// Prayed: confetti, the streak counting up, and words to keep going.
struct PrayedView: View {
    @Environment(AppModel.self) private var model
    let streakBefore: Int
    let done: () -> Void

    @State private var shownStreak: Int
    @State private var quote = AyatLibrary.shared.prayed.randomElement()

    init(streakBefore: Int, done: @escaping () -> Void) {
        self.streakBefore = streakBefore
        self.done = done
        _shownStreak = State(initialValue: streakBefore)
    }

    private var isNewRecord: Bool {
        model.currentStreak > 1 && model.currentStreak == model.longestStreak && model.currentStreak > streakBefore
    }

    var body: some View {
        ZStack(alignment: .top) {
            ScrollView {
                VStack(spacing: Theme.cardSpacing) {
                    StreakFlame(streak: shownStreak, size: 2.6)
                        .padding(.top)
                    VStack(spacing: 6) {
                        Text("MashaAllah!")
                            .font(.largeTitle.bold())
                        Text("^[\(shownStreak) day](inflect: true) of Fajr in a row")
                            .font(.title3)
                            .contentTransition(.numericText())
                        if isNewRecord {
                            Label("Your longest streak yet", systemImage: "trophy.fill")
                                .font(.headline)
                                .foregroundStyle(.orange)
                                .padding(.top, 4)
                                .reveal(delay: 1.2)
                        }
                    }
                    .multilineTextAlignment(.center)
                    .reveal(delay: 0.2)

                    HadithCard(
                        text: "Whoever prays Fajr is under the protection of Allah.",
                        source: "Sahih Muslim"
                    )
                    .reveal(delay: 0.5)

                    if let quote {
                        AyahCard(quote: quote)
                            .reveal(delay: 0.8)
                    }

                    Button(action: done) {
                        Text("Alhamdulillah")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .reveal(delay: 1.0)
                }
                .padding()
            }
            .scrollIndicators(.hidden)

            ConfettiView()
                .ignoresSafeArea()
        }
        .task(countUp)
    }

    /// Counts the streak up to its new value.
    private func countUp() async {
        try? await Task.sleep(for: .seconds(0.6))
        withAnimation(.spring(duration: 0.8, bounce: 0.4)) {
            shownStreak = model.currentStreak
        }
    }
}
