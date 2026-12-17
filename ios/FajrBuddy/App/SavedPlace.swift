import CoreLocation
import FajrBuddyCore
import Foundation

/// Where Fajr is worked out for: the last location found, kept on the phone.
struct SavedPlace: Codable, Equatable {
    var latitude: Double
    var longitude: Double
    var city: String?

    var coordinates: Coordinates { Coordinates(latitude, longitude) }

    /// Within a few kilometres: the same town, for keeping its name.
    func isNear(_ other: SavedPlace) -> Bool {
        let here = CLLocation(latitude: latitude, longitude: longitude)
        let there = CLLocation(latitude: other.latitude, longitude: other.longitude)
        return here.distance(from: there) < 5_000
    }
}
