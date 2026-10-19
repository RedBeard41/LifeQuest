//
//  PersistenceTests.swift
//  LifeQuestTests
//
//  Created by Gabes mac on 10/19/26.
//

import Testing
import Foundation

@testable import LifeQuest

struct PersistenceTests {
    
    let manager: LocalPersistenceManager
    
    init(){
        self.manager = LocalPersistenceManager()
        
    }

    @Test("Saves and Loads Payload Data", arguments: [
        ([] as [Quest], 0),
        ([Quest(title: "Test", categories: [StatCategory.strength], difficultyMultiplier: 2.0, frequency: QuestFrequency.daily)], 1),
        ([Quest(title: "Test", categories: [StatCategory.intelligence], difficultyMultiplier: 1.0, frequency: QuestFrequency.oneOff),
          Quest(title: "Test2", categories: [StatCategory.focus], difficultyMultiplier: 1.5, frequency: QuestFrequency.daily)], 2)
    ])
    func testPersistence_SavesAndLoadsPayloads(payload: [Quest], expectedCount: Int) throws {
        let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        
        defer {
            try? FileManager.default.removeItem(at: tempURL)
        }
        
        try manager.save(payload, to: tempURL)
        let loadedPayload: [Quest] = try manager.load(from: tempURL)
        
        #expect(loadedPayload.count == expectedCount)
        #expect(loadedPayload == payload)
        
    }

}
