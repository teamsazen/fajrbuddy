import SwiftUI

/// Shakes a view side to side each time [trigger] changes, like a wrong passcode.
struct ShakeOnChange<Trigger: Equatable & Sendable>: ViewModifier {
    let trigger: Trigger
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        if reduceMotion {
            content
        } else {
            content.keyframeAnimator(initialValue: 0.0, trigger: trigger) { view, offset in
                view.offset(x: offset)
            } keyframes: { _ in
                KeyframeTrack {
                    LinearKeyframe(-12, duration: 0.06)
                    LinearKeyframe(12, duration: 0.08)
                    LinearKeyframe(-8, duration: 0.08)
                    LinearKeyframe(8, duration: 0.08)
                    SpringKeyframe(0, duration: 0.2)
                }
            }
        }
    }
}

extension View {
    func shake(on trigger: some Equatable & Sendable) -> some View { modifier(ShakeOnChange(trigger: trigger)) }
}
