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
    
    @Test("Must have enough gold to purchase reward", arguments:
    [
        (49, false),
        (50, true),
        (150, true)
    ])
    func testPurchaseReward_PreventsSequenceBreaking(playerGold: Int, canAfford: Bool)  {
        let sut = ShopViewModel()
        sut.createReward(name: "Test Reward", goldCost: 50)
        let rewardID = sut.availableRewards[0].id
        
        let ableToPurchase = sut.purchaseReward(rewardID: rewardID, currentGold: playerGold)
        
        #expect(ableToPurchase == canAfford)
        
        
    }
    
    @Test("Purchasing reward removes it from the list")
    func testPurchaseReward_RemovesFromAvailableList() {
        let sut = ShopViewModel()
        sut.createReward(name: "Test Reward", goldCost: 50)
        
        let rewardID = sut.availableRewards[0].id
        _ = sut.purchaseReward(rewardID: rewardID, currentGold: 50)
        
        #expect(sut.availableRewards.count == 0)
    }
}
