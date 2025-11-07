//
//  MahjongTile.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import Foundation

enum EmblemVariant: String, CaseIterable {
    case tieus = "tieus"
    case wuisn = "wuisn"
    case tdoie = "tdoie"
}

enum PlacardCategory: String {
    case numeric = "numeric"
    case recover = "recover"
    case defense = "defense"
}

struct TesseraPlacard: Hashable, Identifiable {
    let id: UUID
    var uniqueIdentifier: UUID { id }
    let placardCategory: PlacardCategory
    let emblemVariant: EmblemVariant?
    let numericalValue: Int?
    let iconographyDenomination: String
    
    init(placardCategory: PlacardCategory, emblemVariant: EmblemVariant? = nil, numericalValue: Int? = nil) {
        self.id = UUID()
        self.placardCategory = placardCategory
        self.emblemVariant = emblemVariant
        self.numericalValue = numericalValue
        
        switch placardCategory {
        case .numeric:
            if let emblemVariant = emblemVariant, let numericalValue = numericalValue {
                self.iconographyDenomination = "\(emblemVariant.rawValue)\(numericalValue)"
            } else {
                self.iconographyDenomination = ""
            }
        case .recover:
            if let numericalValue = numericalValue {
                self.iconographyDenomination = "recover\(numericalValue)"
            } else {
                self.iconographyDenomination = ""
            }
        case .defense:
            if let numericalValue = numericalValue {
                self.iconographyDenomination = "defense\(numericalValue)"
            } else {
                self.iconographyDenomination = ""
            }
        }
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(placardCategory)
        hasher.combine(emblemVariant)
        hasher.combine(numericalValue)
    }
    
    static func == (lhs: TesseraPlacard, rhs: TesseraPlacard) -> Bool {
        return lhs.placardCategory == rhs.placardCategory &&
               lhs.emblemVariant == rhs.emblemVariant &&
               lhs.numericalValue == rhs.numericalValue
    }
}
