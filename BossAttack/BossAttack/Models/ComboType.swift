//
//  ComboType.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import Foundation

enum ConfluencePattern {
    case duet // 对子
    case sequential // 顺子
    case triad // 三张相同
    case quaternion // 杠（四张相同）
    
    var amplificationCoefficient: Double {
        switch self {
        case .duet:
            return 1.0
        case .sequential:
            return 1.5
        case .triad:
            return 2.0
        case .quaternion:
            return 3.0
        }
    }
}

struct DiscernedConfluence {
    let confluencePattern: ConfluencePattern
    let tesseraPlacards: [TesseraPlacard]
    
    func computeOffensiveMagnitude(foundationalOffense: Int) -> Int {
        return Int(Double(foundationalOffense) * confluencePattern.amplificationCoefficient)
    }
    
    func computeRecuperativeMagnitude(foundationalRecuperation: Int) -> Int {
        return Int(Double(foundationalRecuperation) * confluencePattern.amplificationCoefficient)
    }
    
    func computeDefensiveAugmentation(foundationalDefense: Int) -> Int {
        switch confluencePattern {
        case .duet:
            return 1
        case .triad:
            return 2
        case .quaternion:
            return 3
        default:
            return 0
        }
    }
}
