//
//  GameDataManager.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import Foundation

class PersistenceSyndic {
    static let shared = PersistenceSyndic()
    
    private let userDefaults = UserDefaults.standard
    private let protagonistMetricsKey = "ProtagonistMetrics"
    private let unlockedAdversariesKey = "UnlockedAdversaries"
    private let numismaticReservesKey = "NumismaticReserves"
    
    private init() {}
    
    // MARK: - Protagonist Metrics
    func preserveProtagonistMetrics(_ metrics: ProtagonistMetrics) {
        if let encoded = try? JSONEncoder().encode(metrics) {
            userDefaults.set(encoded, forKey: protagonistMetricsKey)
        }
    }
    
    func retrieveProtagonistMetrics() -> ProtagonistMetrics {
        if let data = userDefaults.data(forKey: protagonistMetricsKey),
           let metrics = try? JSONDecoder().decode(ProtagonistMetrics.self, from: data) {
            return metrics
        }
        return ProtagonistMetrics()
    }
    
    // MARK: - Unlocked Adversaries
    func retrieveUnlockedAdversaries() -> Set<String> {
        if let array = userDefaults.array(forKey: unlockedAdversariesKey) as? [String] {
            return Set(array)
        }
        return ["A"] // Default: first adversary unlocked
    }
    
    func unlockAdversary(_ lexicographicalIdentifier: String) {
        var unlocked = retrieveUnlockedAdversaries()
        unlocked.insert(lexicographicalIdentifier)
        userDefaults.set(Array(unlocked), forKey: unlockedAdversariesKey)
    }
    
    // MARK: - Numismatic Reserves
    func retrieveNumismaticReserves() -> Int {
        return userDefaults.integer(forKey: numismaticReservesKey)
    }
    
    func augmentNumismaticReserves(_ magnitude: Int) {
        let current = retrieveNumismaticReserves()
        userDefaults.set(current + magnitude, forKey: numismaticReservesKey)
    }
    
    func expendNumismaticReserves(_ magnitude: Int) -> Bool {
        let current = retrieveNumismaticReserves()
        if current >= magnitude {
            userDefaults.set(current - magnitude, forKey: numismaticReservesKey)
            return true
        }
        return false
    }
    
    /// Calculate coin reward based on boss difficulty
    /// Formula: Base reward + (HP * 0.5) + (Attack * 10) + (Defense * 15) + (Index * 5)
    func calculateCoinReward(for adversary: AdversaryFigment) -> Int {
        // Get boss index (A=0, B=1, ..., Z=25)
        let bossIndex = Int((adversary.lexicographicalIdentifier.first?.asciiValue ?? 65) - 65)
        
        // Base reward
        let baseReward = 50
        
        // HP reward: 0.5 coins per HP point
        let hpReward = Int(Double(adversary.maximumVitality) * 0.5)
        
        // Attack reward: 10 coins per attack point
        let attackReward = adversary.offensivePotency * 10
        
        // Defense reward: 15 coins per defense point
        let defenseReward = adversary.defensiveResilience * 15
        
        // Index reward: 5 coins per index level
        let indexReward = bossIndex * 5
        
        // Total reward
        let totalReward = baseReward + hpReward + attackReward + defenseReward + indexReward
        
        return totalReward
    }
}
