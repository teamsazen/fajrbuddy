import SwiftUI

/// An ayah in Arabic with its Urdu meaning and where it's from.
struct AyahCard: View {
    let quote: AyahQuote

    var body: some View {
        VStack(alignment: .trailing, spacing: Theme.cardSpacing) {
            Text(quote.arabic)
                .font(Theme.arabicFont)
                .lineSpacing(10)
                .multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
            Text(quote.urdu)
                .font(Theme.urduFont)
                .lineSpacing(12)
                .multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .foregroundStyle(.secondary)
            HStack {
                Text("Urdu: Fateh Muhammad Jalandhry")
                Spacer()
                Text(verbatim: "\(quote.surahName) \(quote.surah):\(quote.ayah)")
                    .bold()
            }
            .font(.footnote)
            .foregroundStyle(.tertiary)
        }
        .environment(\.layoutDirection, .leftToRight)
        .card()
        .accessibilityElement(children: .combine)
    }
}
