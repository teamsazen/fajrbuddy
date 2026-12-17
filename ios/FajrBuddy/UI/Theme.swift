import SwiftUI

/// The app's shared look, kept in one place.
enum Theme {
    static let cardCornerRadius = 28.0
    static let tileCornerRadius = 18.0
    /// Grouped-list colours: the card sits lighter than the page in both light and dark.
    static let page = Color(.pageBackground)
    static let cardFill = Color(.cardBackground)
    static let cardSpacing = 16.0
    /// The alarm time: big, light and rounded, like the Clock app's.
    static let timeFont = Font.system(.largeTitle, design: .rounded).scaled(by: 1.9).weight(.light)
    static let figureFont = Font.system(.headline, design: .rounded)
    /// Urdu in Nastaliq, as in Rafeeq, following Dynamic Type.
    static let urduFont = Font.custom("NotoNastaliqUrdu-Regular", size: 19, relativeTo: .body)

    /// The Quran's Arabic in DigitalKhatt IndoPak, following Dynamic Type.
    static let arabicFont = Font.custom("DigitalKhattIndoPakRegular", size: 28, relativeTo: .title2)
}
