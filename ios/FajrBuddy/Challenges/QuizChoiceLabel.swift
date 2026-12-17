import SwiftUI

/// One answer, turning green or red once picked.
struct QuizChoiceLabel: View {
    enum State {
        case plain, right, wrong
    }

    let text: String
    let state: State

    var body: some View {
        HStack {
            Text(text)
            Spacer()
            switch state {
            case .plain: EmptyView()
            case .right: Image(systemName: "checkmark.circle.fill").accessibilityLabel("Right")
            case .wrong: Image(systemName: "xmark.circle.fill").accessibilityLabel("Wrong")
            }
        }
        .font(.body.bold())
        .padding()
        .frame(minHeight: 44)
        .foregroundStyle(state == .plain ? AnyShapeStyle(.primary) : AnyShapeStyle(.white))
        .background(background, in: .rect(cornerRadius: Theme.tileCornerRadius))
        .contentShape(.rect)
    }

    private var background: AnyShapeStyle {
        switch state {
        case .plain: AnyShapeStyle(Theme.cardFill)
        case .right: AnyShapeStyle(.green)
        case .wrong: AnyShapeStyle(.red)
        }
    }
}
