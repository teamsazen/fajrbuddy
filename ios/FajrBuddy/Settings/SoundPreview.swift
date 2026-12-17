import AVFoundation
import Observation

/// Plays a few seconds of a sound while picking one.
@MainActor
@Observable
final class SoundPreview {
    private(set) var playing: AlarmSound?
    @ObservationIgnored private var player: AVAudioPlayer?

    func play(_ sound: AlarmSound) {
        stop()
        guard let name = sound.fileName,
              let url = Bundle.main.url(forResource: name, withExtension: nil),
              let player = try? AVAudioPlayer(contentsOf: url) else { return }
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        player.play()
        self.player = player
        playing = sound
    }

    func stop() {
        player?.stop()
        player = nil
        playing = nil
    }
}
