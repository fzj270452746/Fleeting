//
//  GameDataPersistence.swift
//  Fleeting
//
//  Created by Zhao on 2025/11/20.
//

import Foundation

// MARK: - Game Record Entity
struct GameRecordEntity: Codable {
    let recordIdentifier: String
    let achievedScore: Int
    let gameModeDescription: String
    let timestampDate: Date
    let durationSeconds: TimeInterval
    
    var formattedDateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: timestampDate)
    }
    
    var formattedDurationString: String {
        let minutes = Int(durationSeconds) / 60
        let seconds = Int(durationSeconds) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

// MARK: - Game Mode Type
enum GameModeVariant: String, CaseIterable {
    case specificNumeral = "Specific Number"
    case oddOrEvenNumeral = "Odd or Even"
    
    var instructionText: String {
        switch self {
        case .specificNumeral:
            return "Collect all tiles with the specified number"
        case .oddOrEvenNumeral:
            return "Collect all tiles with odd or even numbers"
        }
    }
}

// MARK: - Game Challenge Configuration
struct GameChallengeConfiguration {
    let challengeMode: GameModeVariant
    let targetNumeral: Int?
    let requiresOddNumerals: Bool?
    
    var descriptionText: String {
        switch challengeMode {
        case .specificNumeral:
            if let numeral = targetNumeral {
                return "Collect Number \(numeral)"
            }
            return "Collect Specific Number"
        case .oddOrEvenNumeral:
            if let isOdd = requiresOddNumerals {
                return isOdd ? "Collect Odd Numbers" : "Collect Even Numbers"
            }
            return "Collect Odd or Even"
        }
    }
    
    func validateTile(_ tile: MahjongTileEntity) -> Bool {
        switch challengeMode {
        case .specificNumeral:
            return tile.numeralValue == targetNumeral
        case .oddOrEvenNumeral:
            if let isOdd = requiresOddNumerals {
                return isOdd ? tile.isOddNumeral : tile.isEvenNumeral
            }
            return false
        }
    }
}

// MARK: - Game Data Persistence Manager
class GameDataPersistenceManager {
    
    static let sharedInstance = GameDataPersistenceManager()
    
    let recordsStorageKey = "MahjongGameRecordsArchive"
    
    func archiveGameRecord(_ record: GameRecordEntity) {
        var existingRecords = retrieveAllRecords()
        existingRecords.append(record)
        
        if let encodedData = try? JSONEncoder().encode(existingRecords) {
            UserDefaults.standard.set(encodedData, forKey: recordsStorageKey)
        }
    }
    
    func retrieveAllRecords() -> [GameRecordEntity] {
        guard let archivedData = UserDefaults.standard.data(forKey: recordsStorageKey),
              let decodedRecords = try? JSONDecoder().decode([GameRecordEntity].self, from: archivedData) else {
            return []
        }
        return decodedRecords.sorted { $0.timestampDate > $1.timestampDate }
    }
    
    func obliterateRecord(withIdentifier identifier: String) {
        var existingRecords = retrieveAllRecords()
        existingRecords.removeAll { $0.recordIdentifier == identifier }
        
        if let encodedData = try? JSONEncoder().encode(existingRecords) {
            UserDefaults.standard.set(encodedData, forKey: recordsStorageKey)
        }
    }
    
    func obliterateAllRecords() {
        UserDefaults.standard.removeObject(forKey: recordsStorageKey)
    }
}

