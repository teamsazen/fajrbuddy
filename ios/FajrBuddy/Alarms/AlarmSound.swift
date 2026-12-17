import ActivityKit
import Foundation

/// What the alarm plays. iOS doesn't let apps use its own ringtones, so the choices are
/// the iPhone's default alarm sound and the sounds that come with FajrBuddy. All of them
/// play at the iPhone's ringer and alarm volume.
enum AlarmSound: String, CaseIterable, Identifiable {
    case standard
    case adhan
    case chimes
    case rising
    case classic

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .standard: "iPhone Default"
        case .adhan: "Adhan"
        case .chimes: "Chimes"
        case .rising: "Rising"
        case .classic: "Classic Beep"
        }
    }

    /// The sound's file in the app, or nil for the iPhone's own.
    var fileName: String? {
        switch self {
        case .standard: nil
        case .adhan: "Adhan.caf"
        case .chimes: "Chimes.caf"
        case .rising: "Rising.caf"
        case .classic: "Classic.caf"
        }
    }

    var alertSound: AlertConfiguration.AlertSound {
        fileName.map { .named($0) } ?? .default
    }
}
