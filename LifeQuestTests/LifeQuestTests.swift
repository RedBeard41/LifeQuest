//
//  LifeQuestTests.swift
//  LifeQuestTests
//
//  Created by Gabes mac on 9/2/26.
//

import Testing
@testable import LifeQuest

struct LifeQuestTests {

    @Test("Tests can run") func testEnvironment_IsRunningTests(){
        #expect(true, "This test always passes.")
    }
    
    @Test func testEnvironment_IsConfiguredAndRunning(){
        let sut = CharacterViewModel()
        
        #expect(sut.character.level == 1, "The character model should be initialized with a level of 1")
        
    }

}
