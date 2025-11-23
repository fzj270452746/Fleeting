//
//  FleetingImages.swift
//  Fleeting
//
//  Created by Zhao on 2025/11/20.
//

import UIKit

// MARK: - Mahjong Tile Model
struct MahjongTileEntity {
    let identifier: String
    let numeralValue: Int
    let categoryType: MahjongCategoryType
    let tileVisual: UIImage?
    
    var isOddNumeral: Bool {
        return numeralValue % 2 != 0
    }
    
    var isEvenNumeral: Bool {
        return numeralValue % 2 == 0
    }
}

// MARK: - Mahjong Category Type
enum MahjongCategoryType: String, CaseIterable {
    case bamboo = "Bamboo"
    case character = "Character"
    case circle = "Circle"
    
    var localizedDescription: String {
        return self.rawValue
    }
}

// MARK: - Mahjong Collection Manager
struct MahjongCollectionManager {
    
    static let sharedInstance = MahjongCollectionManager()
    
    let completeTileArray: [MahjongTileEntity]
    
    init() {
        var temporaryArray: [MahjongTileEntity] = []
        
        // Circle tiles (qi 1-9)
        for numeral in 1...9 {
            let tileEntity = MahjongTileEntity(
                identifier: "circle_\(numeral)",
                numeralValue: numeral,
                categoryType: .circle,
                tileVisual: UIImage(named: "qi \(numeral)")
            )
            temporaryArray.append(tileEntity)
        }
        
        // Bamboo tiles (ba 1-9)
        for numeral in 1...9 {
            let tileEntity = MahjongTileEntity(
                identifier: "bamboo_\(numeral)",
                numeralValue: numeral,
                categoryType: .bamboo,
                tileVisual: UIImage(named: "ba \(numeral)")
            )
            temporaryArray.append(tileEntity)
        }
        
        // Character tiles (jiu 1-9)
        for numeral in 1...9 {
            let tileEntity = MahjongTileEntity(
                identifier: "character_\(numeral)",
                numeralValue: numeral,
                categoryType: .character,
                tileVisual: UIImage(named: "jiu \(numeral)")
            )
            temporaryArray.append(tileEntity)
        }
        
        self.completeTileArray = temporaryArray
    }
    
    func retrieveTilesByNumeral(_ numeral: Int) -> [MahjongTileEntity] {
        return completeTileArray.filter { $0.numeralValue == numeral }
    }
    
    func retrieveTilesByCategory(_ category: MahjongCategoryType) -> [MahjongTileEntity] {
        return completeTileArray.filter { $0.categoryType == category }
    }
    
    func retrieveOddTiles() -> [MahjongTileEntity] {
        return completeTileArray.filter { $0.isOddNumeral }
    }
    
    func retrieveEvenTiles() -> [MahjongTileEntity] {
        return completeTileArray.filter { $0.isEvenNumeral }
    }
    
    func generateRandomTileArray(quantity: Int) -> [MahjongTileEntity] {
        return Array(completeTileArray.shuffled().prefix(quantity))
    }
}
