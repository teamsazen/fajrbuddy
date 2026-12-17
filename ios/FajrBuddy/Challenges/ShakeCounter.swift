import CoreMotion
import Foundation
import Observation

/// Counts hard shakes of the phone.
@MainActor
@Observable
final class ShakeCounter {
    /// How hard a shake must be, in g, without gravity.
    static let threshold = 1.6
    /// The least time between two shakes, so one shake isn't counted twice.
    static let gap: TimeInterval = 0.25

    private(set) var shakes = 0
    private(set) var isUnavailable = false
    @ObservationIgnored private let motion = CMMotionManager()
    @ObservationIgnored private var lastShake = Date.distantPast

    func start() {
        guard motion.isDeviceMotionAvailable else {
            isUnavailable = true
            return
        }
        motion.deviceMotionUpdateInterval = 1.0 / 50
        // Updates come on the main queue, where this class lives.
        motion.startDeviceMotionUpdates(to: .main) { [weak self] data, _ in
            guard let acceleration = data?.userAcceleration else { return }
            let strength = (acceleration.x * acceleration.x + acceleration.y * acceleration.y + acceleration.z * acceleration.z).squareRoot()
            MainActor.assumeIsolated { self?.register(strength) }
        }
    }

    func stop() {
        motion.stopDeviceMotionUpdates()
    }

    private func register(_ strength: Double) {
        guard strength > Self.threshold, Date.now.timeIntervalSince(lastShake) > Self.gap else { return }
        lastShake = .now
        shakes += 1
    }
}
