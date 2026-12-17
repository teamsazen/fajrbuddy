import SwiftUI

/// A saying of the Prophet ﷺ, with its source.
struct HadithCard: View {
    let text: LocalizedStringResource
    let source: LocalizedStringResource

    var body: some View {
        VStack(alignment: .leading) {
            Label {
                Text("The Prophet ﷺ said")
            } icon: {
                Image(systemName: "quote.opening")
                    .foregroundStyle(.tint)
            }
            .font(.subheadline.bold())
            .foregroundStyle(.secondary)
            Text(text)
                .font(.title3)
            Text(source)
                .font(.footnote)
                .foregroundStyle(.tertiary)
        }
        .card()
        .accessibilityElement(children: .combine)
    }
}
