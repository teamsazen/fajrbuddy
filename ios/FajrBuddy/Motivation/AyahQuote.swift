import Foundation

/// An ayah with its Urdu meaning, from Rafeeq's Quran text and Fateh Muhammad
/// Jalandhry's translation (Resources/Ayat.json).
struct AyahQuote: Codable, Identifiable, Equatable {
    let surah: Int
    let ayah: Int
    let surahName: String
    let arabic: String
    let urdu: String

    var id: String { "\(surah):\(ayah)" }
}
