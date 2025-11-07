//
//  PlayerStats.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import Foundation

struct ProtagonistMetrics: Codable {
    var maximumVitality: Int
    var currentVitality: Int
    var foundationalOffensivePotency: Int
    var foundationalDefensiveResilience: Int
    var recuperativeMagnitude: Int
    
    // Enhancement expenditures
    var vitalityEnhancementExpenditure: Int
    var offensiveEnhancementExpenditure: Int
    var defensiveEnhancementExpenditure: Int
    var recuperativeEnhancementExpenditure: Int
    
    init() {
        self.maximumVitality = 100
        self.currentVitality = 100
        self.foundationalOffensivePotency = 10
        self.foundationalDefensiveResilience = 2
        self.recuperativeMagnitude = 5
        
        self.vitalityEnhancementExpenditure = 50
        self.offensiveEnhancementExpenditure = 50
        self.defensiveEnhancementExpenditure = 50
        self.recuperativeEnhancementExpenditure = 50
    }
    
    mutating func rejuvenateVitality() {
        self.currentVitality = self.maximumVitality
    }
}
