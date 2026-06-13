import Foundation
import SwiftUI

enum PassType: String, Codable, CaseIterable {
    case metro = "metro"
    case driverLicense = "driverLicense"
    case passport = "passport"
    case custom = "custom"

    var displayName: String {
        switch self {
        case .metro: return "Κάρτα Μετρό"
        case .driverLicense: return "Δίπλωμα Οδήγησης"
        case .passport: return "Διαβατήριο"
        case .custom: return "Custom Pass"
        }
    }

    var icon: String {
        switch self {
        case .metro: return "tram.fill"
        case .driverLicense: return "car.fill"
        case .passport: return "book.fill"
        case .custom: return "creditcard.fill"
        }
    }

    var color: Color {
        switch self {
        case .metro: return Color(red: 0.10, green: 0.34, blue: 0.63)
        case .driverLicense: return Color(red: 0.18, green: 0.29, blue: 0.13)
        case .passport: return Color(red: 0.55, green: 0.10, blue: 0.18)
        case .custom: return Color(red: 0.30, green: 0.20, blue: 0.60)
        }
    }
}

struct PassField: Identifiable, Codable {
    var id = UUID()
    var label: String
    var value: String
}

struct WalletPass: Identifiable, Codable {
    var id = UUID()
    var type: PassType
    var holderName: String
    var fields: [PassField]
    var scannedCode: String?
    var expiryDate: String?
    var createdAt: Date = Date()
}
