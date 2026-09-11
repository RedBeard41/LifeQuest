//
//  ShopViewModleTests.swift
//  LifeQuestTests
//
//  Created by Gabes mac on 9/10/26.
//

import Testing
@testable import LifeQuest

struct ShopViewModleTests {

    @Test("Created Reward gets added to list") func testCreateReward_AddToActiveList() {
        let sut = ShopViewModel()
        
        sut.createReward(name: "Test Reward", goldCost: 10)
        
        #expect(sut.availableRewards.count == 1)
    }
    
    @Test("No Duplicate rewards can be added")
    func testCreateReward_PreventDuplicates() {
        let sut = ShopViewModel()
        
        sut.createReward(name: "Test Reward", goldCost: 10)
        sut.createReward(name: "Test Reward", goldCost: 10)
        
        #expect(sut.availableRewards.count == 1)
    }
    
    @Test("Created Rewards cannot have a negative cost", arguments:
        [
            (50,50),
            (0,0),
            (-100,0)
        ])
    func testCreateReward_PreventsNegativeCosts(inputCost: Int, expectedCost: Int ) {
        let sut = ShopViewModel()
        
        sut.createReward(name: "Test Reward", goldCost: inputCost)
        
        let cost = sut.availableRewards[0].goldCost
        #expect(cost == expectedCost)
    }
    
    

}
