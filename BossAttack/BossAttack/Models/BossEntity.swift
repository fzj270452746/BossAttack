//
//  BossEntity.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import Foundation

struct AdversaryFigment: Codable {
    let lexicographicalIdentifier: String // A-Z
    let appellation: String
    let iconographyDenomination: String
    var maximumVitality: Int
    var currentVitality: Int
    let offensivePotency: Int
    let defensiveResilience: Int
    
    init(lexicographicalIdentifier: String, appellation: String, iconographyDenomination: String, maximumVitality: Int, offensivePotency: Int, defensiveResilience: Int) {
        self.lexicographicalIdentifier = lexicographicalIdentifier
        self.appellation = appellation
        self.iconographyDenomination = iconographyDenomination
        self.maximumVitality = maximumVitality
        self.currentVitality = maximumVitality
        self.offensivePotency = offensivePotency
        self.defensiveResilience = defensiveResilience
    }
    
    static func fabricateAdversaries() -> [AdversaryFigment] {
        var adversaries: [AdversaryFigment] = []
        let alphabeticalSequence = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
        
        for (ordinalIndex, character) in alphabeticalSequence.enumerated() {
            let lexicographicalIdentifier = String(character)
            let iconographyDenomination = "monster-\(character.lowercased())"
            
            // Adversary A commences with 120 HP, 5 attack, 3 defense
            // Each subsequent adversary escalates more significantly
            let foundationalVitality = 120
            let foundationalOffense = 5
            let foundationalDefense = 3
            
            // Progressive scaling: earlier adversaries increase slowly, later ones increase faster
            let vitalityCoefficient = ordinalIndex < 10 ? Double(ordinalIndex) * 1.2 : Double(ordinalIndex) * 1.8
            let offenseCoefficient = ordinalIndex < 10 ? Double(ordinalIndex) * 0.8 : Double(ordinalIndex) * 1.5
            let defenseCoefficient = ordinalIndex < 10 ? Double(ordinalIndex) * 0.6 : Double(ordinalIndex) * 1.2
            
            let maximumVitality = foundationalVitality + Int(vitalityCoefficient * 20)
            let offensivePotency = foundationalOffense + Int(offenseCoefficient * 3)
            let defensiveResilience = foundationalDefense + Int(defenseCoefficient)
            
            let adversary = AdversaryFigment(
                lexicographicalIdentifier: lexicographicalIdentifier,
                appellation: "Boss \(lexicographicalIdentifier)",
                iconographyDenomination: iconographyDenomination,
                maximumVitality: maximumVitality,
                offensivePotency: offensivePotency,
                defensiveResilience: defensiveResilience
            )
            adversaries.append(adversary)
        }
        
        return adversaries
    }
}
