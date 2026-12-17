import FajrBuddyCore
import SwiftUI

/// Type out a phrase exactly; it's checked as you type.
struct TypingChallengeView: View {
    let onComplete: () -> Void

    @State private var phrase = TypingPhrase.all.randomElement() ?? TypingPhrase.all[0]
    @State private var typed = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.cardSpacing) {
            Text("Type this exactly:")
                .foregroundStyle(.secondary)
            Text(phrase)
                .font(.title2.bold())
                .textSelection(.disabled)
            TextField("Type here", text: $typed, axis: .vertical)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Theme.cardFill, in: .rect(cornerRadius: Theme.cardCornerRadius))
                .focused($isFocused)
        }
        .onAppear { isFocused = true }
        .onChange(of: typed) { _, text in
            if TypingPhrase.matches(text, phrase) { onComplete() }
        }
    }
}
