//
//  CharacterViewModelTests.swift
//  LifeQuestTests
//
//  Created by Gabes mac on 9/4/26.
//

import Testing
@testable import LifeQuest

struct CharacterViewModelTests {

    @Test("stats cannot exceed cap of 100", arguments:
        [
            (50,10,60),
            (89,10, 99),
            (95, 15, 99),
            (99, 100, 99)
        ]
    )
    func testAddStat_RespectsBoundaryCap(startStat: Int, statToAdd: Int, expectedResult: Int) {
//        Arrange
        let sut = CharacterViewModel()
        sut.character.strength = startStat
        
        //        Act
        sut.addStat(category: .strength, amount: statToAdd)
//        Assert
        #expect(sut.character.strength == expectedResult)
    }
    
    @Test("Negative values should be ignored", arguments:
            [
                (10,-5,10)
            ]
    )
    func testAddStat_IgnoresNegativeInputs(startStat: Int, statToAdd: Int, expectedResult: Int) {
        let sut = CharacterViewModel()
        sut.character.strength = startStat
        
        sut.addStat(category: .strength, amount: statToAdd)
        
        #expect(sut.character.strength == expectedResult)
    }
    
    @Test("Adding to strength must leave intelligence, focus, and charisma unchanged")
    func testAddStat_ModifiesOnlyTargetCategory() {
        let sut = CharacterViewModel()
        sut.character.strength = 10
        
        sut.addStat(category: .strength, amount: 15)
        
        #expect(sut.character.intelligence == 0)
        #expect(sut.character.focus == 0)
        #expect(sut.character.charisma == 0)
    }
    
    
    @Test("Missing task cannot cause stat to drop to negative numbers", arguments:
        [
            (10,5,5),
            (5,5,0),
            (3,5,0)
        ]
    )
    func testDeductStat_RespectsZeroFloor(startStat: Int, deductAmount: Int, expectedResult: Int) {
        let sut = CharacterViewModel()
        sut.character.strength = startStat
        
        sut.deductStat(category: .strength, amount: deductAmount)
        
        #expect(sut.character.strength == expectedResult)
            
    }
    
    @Test("Must reject negative inputs", arguments:
        [
            (10,-5,10),
          
        ]
    )
    func testDeductStat_IgnoresNegativeInputs(startStat: Int, deductAmount: Int, expectedResult: Int) {
        let sut = CharacterViewModel()
        sut.character.strength = startStat
        
        sut.deductStat(category: .strength, amount: deductAmount)
        
        #expect(sut.character.strength == expectedResult)
            
    }
    
    @Test("Xp threshold is 1000, excess XP must carry over", arguments:
        [
            (0,500,1,500),
            (500,500,2,0),
            (800,500,2,300),
            (100,2400,3,500)
          
        ]
    )
    func testGainXp_TriggersLevelUpAndrollover(startXP: Int, gainedXP: Int, expectedLevel: Int, expectedXP: Int) {
        let sut = CharacterViewModel()
        sut.character.currentXp = startXP
        
        sut.gainXp(amount: gainedXP)
        
        #expect(sut.character.level == expectedLevel)
        #expect(sut.character.currentXp == expectedXP)
        
            
    }
    
    @Test("Earning Negative xp should not cause a level up or xp change", arguments:
        [
            (500, -100,1,500),
          
        ]
    )
    func testGainXp_IgnoresNegativeInputs(startXP: Int, gainedXP: Int, expectedLevel: Int, expectedXP: Int) {
        let sut = CharacterViewModel()
        sut.character.currentXp = startXP
        
        sut.gainXp(amount: gainedXP)
        
        #expect(sut.character.level == expectedLevel)
        #expect(sut.character.currentXp == expectedXP)
        
            
    }
    
    @Test("Adding Gold cannot exceed Cap", arguments:
    [
        (100,50, 150),
        (99000,999,99999),
        (99000, 5000, 99999)
    ])
    func testAddgold_EnfocesMaximumCap(startGold: Int, addedGold: Int, expectedResult: Int) {
        let sut = CharacterViewModel()
        sut.character.gold = startGold
        
        sut.addGold(amount: addedGold)
        
        #expect(sut.character.gold == expectedResult)
    }
    
    @Test("Cannot add negative gold", arguments:
    [
        (100, -50, 100)
    ])
    func testAddGold_IgnoresNegativeInputs(startGold: Int, addedGold: Int, expectedResult: Int) {
        let sut = CharacterViewModel()
        sut.character.gold = startGold
        
        sut.addGold(amount: addedGold)
        
        #expect(sut.character.gold == expectedResult)
    }
    
    @Test("Cannot deduct below zero", arguments:
    [
        (100,50,50),
        (50,50,0),
        (50,100,0)
    ])
    func testDeductGold_RespectsZeroFloor(startGold: Int, deductedGold: Int, expectedResult: Int) {
        let sut = CharacterViewModel()
        sut.character.gold = startGold
        
        sut.deductGold(amount: deductedGold)
        
        #expect(sut.character.gold == expectedResult)
    }
    
    @Test("Cannot deduct negative gold", arguments:
            [
                (100, -50, 100)
            ])
    func testDeductGold_IgnoresNegativeInputs(startGold: Int, deductedGold: Int, expectedResult: Int) {
        let sut = CharacterViewModel()
        sut.character.gold = startGold
        
        sut.deductGold(amount: deductedGold)
        
        #expect(sut.character.gold == expectedResult)
    }
    
    @Test("Apply drain reduces character XP and floors at 0", arguments: [
        (1000,300,700),
        (100,300,0),
        (1000, 0, 1000)
    ])
    func testApplyDrain_ReducesXP(initialXP: Int, drainAmount: Int, expectedXP: Int){
        let sut = CharacterViewModel()
        sut.character.currentXp = initialXP
        
        sut.applyDrain(XPAmount: drainAmount)
        
        #expect(sut.character.currentXp == expectedXP)
    }
    
}
