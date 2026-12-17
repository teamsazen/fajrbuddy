import SwiftUI

/// Brings a view in when it first appears: rising and fading after [delay],
/// or only fading with Reduce Motion on.
struct Reveal: ViewModifier {
    let delay: Double
    @State private var isShown = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        content
            .opacity(isShown ? 1 : 0)
            .offset(y: isShown || reduceMotion ? 0 : 24)
            .scaleEffect(isShown || reduceMotion ? 1 : 0.97)
            .onAppear(perform: show)
    }

    private func show() {
        withAnimation(.spring(duration: 0.6, bounce: 0.25).delay(delay)) {
            isShown = true
        }
    }
}

extension View {
    func reveal(delay: Double = 0) -> some View { modifier(Reveal(delay: delay)) }
}
