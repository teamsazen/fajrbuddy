import SwiftUI

/// After the challenges: the sun comes up, and the intention for Fajr.
struct WakeDoneView: View {
    let mode: WakeSession.Mode
    let done: () -> Void

    @State private var quote = AyatLibrary.shared.wake.randomElement()

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.cardSpacing) {
                SunriseView()
                    .padding(.top)

                VStack(spacing: 8) {
                    Text("InshaAllah")
                        .font(.largeTitle.bold())
                    Text("With the help of Allah, and for the sake of Allah, you will pray Fajr.")
                        .font(.title3)
                        .multilineTextAlignment(.center)
                    Text(verbatim: "اللہ کی مدد سے، اللہ کی رضا کے لیے، آپ فجر ادا کریں گے، ان شاء اللہ")
                        .font(Theme.urduFont)
                        .lineSpacing(10)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                        .environment(\.layoutDirection, .rightToLeft)
                }
                .reveal(delay: 0.6)

                if let quote {
                    AyahCard(quote: quote)
                        .reveal(delay: 1.1)
                }

                if mode == .practice {
                    Text("That’s what the alarm will ask of you at Fajr.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Button(action: done) {
                    Text("Bismillah")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .reveal(delay: 1.5)
            }
            .padding(.bottom)
        }
        .scrollIndicators(.hidden)
    }
}
