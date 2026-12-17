import SwiftUI

/// The sun coming up over the horizon, its glow gently breathing.
/// With Reduce Motion on, it's simply there.
struct SunriseView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var hasRisen = false

    var body: some View {
        ZStack(alignment: .bottom) {
            PhaseAnimator([false, true]) { breathing in
                Circle()
                    .fill(RadialGradient(colors: [.orange.opacity(0.45), .clear], center: .center, startRadius: 30, endRadius: 120))
                    .frame(width: 240, height: 240)
                    .scaleEffect(breathing && !reduceMotion ? 1.12 : 0.95)
            } animation: { _ in
                .easeInOut(duration: 2.2)
            }
            .offset(y: 120)

            Circle()
                .fill(LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom))
                .frame(width: 120, height: 120)
                .offset(y: hasRisen || reduceMotion ? 50 : 130)
        }
        .frame(width: 240, height: 110)
        .clipped()
        .overlay(alignment: .bottom) {
            Capsule()
                .fill(.tint)
                .frame(height: 3)
        }
        .onAppear(perform: rise)
        .accessibilityHidden(true)
    }

    private func rise() {
        withAnimation(.spring(duration: 1.6, bounce: 0.15).delay(0.2)) {
            hasRisen = true
        }
    }
}
