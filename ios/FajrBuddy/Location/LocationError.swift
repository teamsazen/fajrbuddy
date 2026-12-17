import Foundation

enum LocationError: Error {
    case denied
    case unavailable

    var message: LocalizedStringResource {
        switch self {
        case .denied: "Location access is off for FajrBuddy. Turn it on in Settings so the app can work out Fajr where you are."
        case .unavailable: "Your location couldn’t be found. Try again in a moment."
        }
    }
}
