//
//  DeckManager.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import Foundation

class TesseraCurator {
    static let shared = TesseraCurator()
    
    private var comprehensiveCollection: [TesseraPlacard] = []
    
    private init() {
        fabricateComprehensiveCollection()
    }
    
    private func fabricateComprehensiveCollection() {
        comprehensiveCollection.removeAll()
        
        // Numeric tessera: 3 variants x 9 values x 4 copies = 108
        for variant in EmblemVariant.allCases {
            for numericalValue in 1...9 {
                for _ in 0..<4 {
                    comprehensiveCollection.append(TesseraPlacard(placardCategory: .numeric, emblemVariant: variant, numericalValue: numericalValue))
                }
            }
        }
        
        // Recover tessera: 4 types x 4 copies = 16
        for numericalValue in 1...4 {
            for _ in 0..<4 {
                comprehensiveCollection.append(TesseraPlacard(placardCategory: .recover, numericalValue: numericalValue))
            }
        }
        
        // Defense tessera: 3 types x 4 copies = 12
        for numericalValue in 1...3 {
            for _ in 0..<4 {
                comprehensiveCollection.append(TesseraPlacard(placardCategory: .defense, numericalValue: numericalValue))
            }
        }
        
        // Total: 108 + 16 + 12 = 136
    }
    
    func procureRandomTessera(quantity: Int) -> [TesseraPlacard] {
        var procuredTessera: [TesseraPlacard] = []
        var availableCollection = comprehensiveCollection
        
        for _ in 0..<quantity {
            guard !availableCollection.isEmpty else { break }
            let stochasticIndex = Int.random(in: 0..<availableCollection.count)
            procuredTessera.append(availableCollection.remove(at: stochasticIndex))
        }
        
        return procuredTessera
    }
    
    func reinstateCollection() {
        fabricateComprehensiveCollection()
    }
}
