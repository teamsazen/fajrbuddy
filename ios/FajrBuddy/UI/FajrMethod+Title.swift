import FajrBuddyCore
import Foundation

extension FajrMethod {
    var title: LocalizedStringResource {
        switch self {
        case .karachi: "University of Islamic Sciences, Karachi"
        case .muslimWorldLeague: "Muslim World League"
        case .northAmerica: "ISNA (North America)"
        case .egyptian: "Egyptian General Authority"
        case .ummAlQura: "Umm al-Qura, Makkah"
        case .dubai: "Dubai"
        case .moonSightingCommittee: "Moonsighting Committee"
        case .kuwait: "Kuwait"
        case .qatar: "Qatar"
        case .singapore: "Singapore"
        case .turkey: "Diyanet, Turkey"
        case .tehran: "Institute of Geophysics, Tehran"
        }
    }
}
