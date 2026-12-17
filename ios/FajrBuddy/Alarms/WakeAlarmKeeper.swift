import AVFoundation
import UIKit

/// Keeps the alarm going while the challenges are open, until the last one is done:
/// - when the alarm itself has gone quiet, plays its sound in the app, looping, even
///   with the app in the background or the iPhone on Silent;
/// - keeps a backup alarm a minute ahead, so closing the app makes it ring again;
/// - keeps the screen from locking.
@MainActor
final class WakeAlarmKeeper {
    /// How often it checks the alarm and pushes the backup back.
    static let beat: Duration = .seconds(2)
    static let backupEvery = 15

    private let scheduler = AlarmScheduler()
    private var player: AVAudioPlayer?
    private var task: Task<Void, Never>?

    func start(sound: AlarmSound, isTest: Bool) {
        stop()
        UIApplication.shared.isIdleTimerDisabled = true
        task = Task { [weak self] in
            var beats = 0
            while !Task.isCancelled {
                if beats % Self.backupEvery == 0 {
                    try? await self?.scheduler.pushBackup(in: AlarmScheduler.backupLead, sound: sound, isTest: isTest)
                }
                self?.update(sound: sound)
                beats += 1
                try? await Task.sleep(for: Self.beat)
            }
        }
    }

    func stop() {
        task?.cancel()
        task = nil
        player?.stop()
        player = nil
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
        UIApplication.shared.isIdleTimerDisabled = false
    }

    /// The alarm's own ringing wins (it's at the alarm volume); the app's sound fills in when it stops.
    private func update(sound: AlarmSound) {
        if scheduler.isRinging {
            if player?.isPlaying == true {
                player?.pause()
                AlarmLog.add("Alarm ringing; app sound paused")
            }
        } else if player?.isPlaying != true {
            play(sound)
        }
    }

    private func play(_ sound: AlarmSound) {
        if player == nil {
            // The iPhone's own alarm sound isn't available to apps; Classic is closest.
            let name = sound.fileName ?? AlarmSound.classic.fileName
            guard let name, let url = Bundle.main.url(forResource: name, withExtension: nil),
                  let player = try? AVAudioPlayer(contentsOf: url) else { return }
            player.numberOfLoops = -1
            player.volume = 1
            self.player = player
        }
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default)
        try? session.setActive(true)
        player?.play()
        AlarmLog.add("App playing the alarm sound")
    }
}
