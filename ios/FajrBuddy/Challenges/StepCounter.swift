import CoreMotion
import Observation

/// Counts steps from now, with the iPhone's motion sensor.
@MainActor
@Observable
final class StepCounter {
    private(set) var steps = 0
    private(set) var isUnavailable = false
    @ObservationIgnored private let pedometer = CMPedometer()

    func start() {
        guard CMPedometer.isStepCountingAvailable() else {
            isUnavailable = true
            return
        }
        pedometer.startUpdates(from: .now, withHandler: Self.handler { [weak self] steps in
            self?.steps = steps
        })
    }

    func stop() {
        pedometer.stopUpdates()
    }

    /// The pedometer calls back off the main thread; hop to it with just the count.
    private nonisolated static func handler(_ update: @escaping @MainActor (Int) -> Void) -> CMPedometerHandler {
        { data, _ in
            guard let steps = data?.numberOfSteps.intValue else { return }
            Task { @MainActor in update(steps) }
        }
    }
}
