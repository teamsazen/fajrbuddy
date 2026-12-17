import SwiftUI

/// A sound's name, with a speaker while it plays and a tick when it's the alarm's.
struct SoundRow: View {
    let sound: AlarmSound
    let isPicked: Bool
    let isPlaying: Bool

    var body: some View {
        HStack {
            Text(sound.title)
            if isPlaying {
                Image(systemName: "speaker.wave.2.fill")
                    .foregroundStyle(.secondary)
                    .symbolEffect(.variableColor.iterative)
                    .accessibilityLabel("Playing")
            }
            Spacer()
            if isPicked {
                Image(systemName: "checkmark")
                    .foregroundStyle(.tint)
                    .bold()
                    .accessibilityLabel("Selected")
            }
        }
        .contentShape(.rect)
    }
}
