import CoreLocation
import MapKit

/// Finds the phone's location once, and the name of its city.
struct LocationService {
    func currentPlace() async throws -> SavedPlace {
        // Holding a session asks for When In Use access the first time.
        let session = CLServiceSession(authorization: .whenInUse)
        defer { session.invalidate() }

        for try await update in CLLocationUpdate.liveUpdates() {
            if update.authorizationDenied || update.authorizationDeniedGlobally || update.authorizationRestricted {
                throw LocationError.denied
            }
            if let location = update.location {
                let city = await cityName(at: location)
                return SavedPlace(latitude: location.coordinate.latitude, longitude: location.coordinate.longitude, city: city)
            }
        }
        throw LocationError.unavailable
    }

    /// The city's name, or nil when it can't be looked up (offline, for one).
    private func cityName(at location: CLLocation) async -> String? {
        guard let request = MKReverseGeocodingRequest(location: location) else { return nil }
        let items = try? await request.mapItems
        return items?.first?.addressRepresentations?.cityName
    }
}
