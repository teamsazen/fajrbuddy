import Foundation

/// The ways of working out Fajr that the app offers. Stored by raw value.
/// Karachi is the default, as in Rafeeq.
public enum FajrMethod: String, CaseIterable, Identifiable, Sendable {
    case karachi
    case muslimWorldLeague
    case northAmerica
    case egyptian
    case ummAlQura
    case dubai
    case moonSightingCommittee
    case kuwait
    case qatar
    case singapore
    case turkey
    case tehran

    public static let standard = FajrMethod.karachi

    public var id: Self { self }

    /// The angle-based high-latitude rule is Rafeeq's default too.
    var parameters: CalculationParameters {
        let method: CalculationMethod = switch self {
        case .karachi: .karachi
        case .muslimWorldLeague: .muslimWorldLeague
        case .northAmerica: .northAmerica
        case .egyptian: .egyptian
        case .ummAlQura: .ummAlQura
        case .dubai: .dubai
        case .moonSightingCommittee: .moonSightingCommittee
        case .kuwait: .kuwait
        case .qatar: .qatar
        case .singapore: .singapore
        case .turkey: .turkey
        case .tehran: .tehran
        }
        return method.parameters().with(madhab: .hanafi, rule: .twilightAngle)
    }
}
