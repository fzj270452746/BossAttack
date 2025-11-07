//
//  ComboDetector.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import Foundation

class ConfluenceDiscerner {
    static let shared = ConfluenceDiscerner()
    
    private init() {}
    
    func discernConfluences(from tesseraPlacards: [TesseraPlacard]) -> [DiscernedConfluence] {
        var confluences: [DiscernedConfluence] = []
        var residualTessera = tesseraPlacards
        
        // Check for Quaternion (4 of a kind) - highest priority
        confluences.append(contentsOf: discernQuaternions(from: &residualTessera))
        
        // Check for Triads (3 of a kind)
        confluences.append(contentsOf: discernTriads(from: &residualTessera))
        
        // Check for Sequential patterns
        confluences.append(contentsOf: discernSequentialPatterns(from: &residualTessera))
        
        // Check for Duets
        confluences.append(contentsOf: discernDuets(from: &residualTessera))
        
        // Verify all tiles are used - if there are residual tiles, return empty array
        if !residualTessera.isEmpty {
            return []
        }
        
        return confluences
    }
    
    func validateCompleteMatch(from tesseraPlacards: [TesseraPlacard]) -> Bool {
        let confluences = discernConfluences(from: tesseraPlacards)
        if confluences.isEmpty {
            return false
        }
        
        // Verify all tiles are accounted for
        let utilizedTiles = Set(confluences.flatMap { $0.tesseraPlacards.map { $0.id } })
        let selectedTiles = Set(tesseraPlacards.map { $0.id })
        
        return utilizedTiles == selectedTiles
    }
    
    private func discernQuaternions(from tesseraPlacards: inout [TesseraPlacard]) -> [DiscernedConfluence] {
        var quaternions: [DiscernedConfluence] = []
        var tesseraGroups: [TesseraPlacard: [TesseraPlacard]] = [:]
        
        // Group tiles by their characteristics (not by ID)
        for tessera in tesseraPlacards {
            let keyTessera = TesseraPlacard(placardCategory: tessera.placardCategory, emblemVariant: tessera.emblemVariant, numericalValue: tessera.numericalValue)
            tesseraGroups[keyTessera, default: []].append(tessera)
        }
        
        for (_, group) in tesseraGroups {
            if group.count >= 4 {
                let quaternionTessera = Array(group.prefix(4))
                quaternions.append(DiscernedConfluence(confluencePattern: .quaternion, tesseraPlacards: quaternionTessera))
                
                // Remove utilized tessera using IDs
                let utilizedIds = Set(quaternionTessera.map { $0.id })
                tesseraPlacards.removeAll { utilizedIds.contains($0.id) }
            }
        }
        
        return quaternions
    }
    
    private func discernTriads(from tesseraPlacards: inout [TesseraPlacard]) -> [DiscernedConfluence] {
        var triads: [DiscernedConfluence] = []
        var tesseraGroups: [TesseraPlacard: [TesseraPlacard]] = [:]
        
        // Group tiles by their characteristics (not by ID)
        for tessera in tesseraPlacards {
            let keyTessera = TesseraPlacard(placardCategory: tessera.placardCategory, emblemVariant: tessera.emblemVariant, numericalValue: tessera.numericalValue)
            tesseraGroups[keyTessera, default: []].append(tessera)
        }
        
        for (_, group) in tesseraGroups {
            if group.count >= 3 {
                let triadTessera = Array(group.prefix(3))
                triads.append(DiscernedConfluence(confluencePattern: .triad, tesseraPlacards: triadTessera))
                
                // Remove utilized tessera using IDs
                let utilizedIds = Set(triadTessera.map { $0.id })
                tesseraPlacards.removeAll { utilizedIds.contains($0.id) }
            }
        }
        
        return triads
    }
    
    private func discernSequentialPatterns(from tesseraPlacards: inout [TesseraPlacard]) -> [DiscernedConfluence] {
        var sequentialPatterns: [DiscernedConfluence] = []
        
        // Group tessera by variant
        var tesseraByVariant: [EmblemVariant: [TesseraPlacard]] = [:]
        for tessera in tesseraPlacards {
            if tessera.placardCategory == .numeric, let variant = tessera.emblemVariant {
                tesseraByVariant[variant, default: []].append(tessera)
            }
        }
        
        // Check for sequential patterns in each variant
        for (variant, variantTessera) in tesseraByVariant {
            var numericalGroups: [Int: [TesseraPlacard]] = [:]
            for tessera in variantTessera {
                if let numericalValue = tessera.numericalValue {
                    numericalGroups[numericalValue, default: []].append(tessera)
                }
            }
            
            // Find sequential patterns of 3 consecutive values
            for initialValue in 1...7 {
                if let group1 = numericalGroups[initialValue],
                   let group2 = numericalGroups[initialValue + 1],
                   let group3 = numericalGroups[initialValue + 2],
                   !group1.isEmpty && !group2.isEmpty && !group3.isEmpty {
                    
                    // Use actual tiles from the groups
                    let tessera1 = group1[0]
                    let tessera2 = group2[0]
                    let tessera3 = group3[0]
                    
                    sequentialPatterns.append(DiscernedConfluence(confluencePattern: .sequential, tesseraPlacards: [tessera1, tessera2, tessera3]))
                    
                    // Remove used tiles from groups
                    numericalGroups[initialValue] = Array(group1.dropFirst())
                    numericalGroups[initialValue + 1] = Array(group2.dropFirst())
                    numericalGroups[initialValue + 2] = Array(group3.dropFirst())
                    
                    // Remove from tessera array
                    if let index1 = tesseraPlacards.firstIndex(where: { $0.id == tessera1.id }) {
                        tesseraPlacards.remove(at: index1)
                    }
                    if let index2 = tesseraPlacards.firstIndex(where: { $0.id == tessera2.id }) {
                        tesseraPlacards.remove(at: index2)
                    }
                    if let index3 = tesseraPlacards.firstIndex(where: { $0.id == tessera3.id }) {
                        tesseraPlacards.remove(at: index3)
                    }
                }
            }
        }
        
        return sequentialPatterns
    }
    
    private func discernDuets(from tesseraPlacards: inout [TesseraPlacard]) -> [DiscernedConfluence] {
        var duets: [DiscernedConfluence] = []
        var tesseraGroups: [TesseraPlacard: [TesseraPlacard]] = [:]
        
        // Group tiles by their characteristics (not by ID)
        for tessera in tesseraPlacards {
            // Create a key tessera without ID for grouping
            let keyTessera = TesseraPlacard(placardCategory: tessera.placardCategory, emblemVariant: tessera.emblemVariant, numericalValue: tessera.numericalValue)
            tesseraGroups[keyTessera, default: []].append(tessera)
        }
        
        for (_, group) in tesseraGroups {
            if group.count >= 2 {
                let duetTessera = Array(group.prefix(2))
                duets.append(DiscernedConfluence(confluencePattern: .duet, tesseraPlacards: duetTessera))
                
                // Remove utilized tessera using IDs
                let utilizedIds = Set(duetTessera.map { $0.id })
                tesseraPlacards.removeAll { utilizedIds.contains($0.id) }
            }
        }
        
        return duets
    }
}
