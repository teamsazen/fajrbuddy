import SwiftUI

/// A plain rounded card on the page, like the Health and Fitness apps'.
struct Card: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.cardFill, in: .rect(cornerRadius: Theme.cardCornerRadius))
    }
}

extension View {
    func card() -> some View { modifier(Card()) }
}
