import SwiftUI

/// A settings row as Rafeeq draws them: a tinted icon and title, the value on the trailing side.
struct SettingsRowLabel<Value: View>: View {
    let title: LocalizedStringResource
    let systemImage: String
    @ViewBuilder let value: Value

    var body: some View {
        LabeledContent {
            value
                .foregroundStyle(.secondary)
                .lineLimit(1)
        } label: {
            Label {
                Text(title)
                    .foregroundStyle(.primary)
            } icon: {
                Image(systemName: systemImage)
                    .foregroundStyle(.tint)
            }
        }
    }
}

extension SettingsRowLabel where Value == EmptyView {
    init(title: LocalizedStringResource, systemImage: String) {
        self.init(title: title, systemImage: systemImage) { EmptyView() }
    }
}
