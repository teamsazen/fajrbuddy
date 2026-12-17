import SwiftUI

/// Picks the alarm sound; tapping one plays it.
struct SoundScreen: View {
    @Environment(AppModel.self) private var model
    @State private var preview = SoundPreview()

    var body: some View {
        List {
            Section {
                ForEach(AlarmSound.allCases) { sound in
                    Button {
                        pick(sound)
                    } label: {
                        SoundRow(sound: sound, isPicked: model.sound == sound, isPlaying: preview.playing == sound)
                    }
                    .tint(.primary)
                }
            } footer: {
                Text("iOS doesn’t let apps use its own ringtones, so these are the iPhone’s default alarm sound and FajrBuddy’s own. Every sound plays at your ringer and alarm volume.")
            }
        }
        .navigationTitle("Sound")
        .onDisappear(perform: preview.stop)
    }

    private func pick(_ sound: AlarmSound) {
        model.sound = sound
        preview.play(sound)
    }
}
