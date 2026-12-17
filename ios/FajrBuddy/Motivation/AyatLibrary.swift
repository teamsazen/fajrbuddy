import Foundation

/// The ayat shown at each moment: after waking, after praying, and after missing Fajr.
struct AyatLibrary: Codable {
    let wake: [AyahQuote]
    let prayed: [AyahQuote]
    let missed: [AyahQuote]

    static let shared: AyatLibrary = {
        guard let url = Bundle.main.url(forResource: "Ayat", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let library = try? JSONDecoder().decode(AyatLibrary.self, from: data)
        else { return AyatLibrary(wake: [], prayed: [], missed: []) }
        return library
    }()
}
