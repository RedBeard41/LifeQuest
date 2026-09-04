//
//  ShopViewModel.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/4/26.
//

import Foundation
import Combine

class ShopViewModel: ObservableObject {
    
    @Published var availableRewards: [Reward] = []
    
    func createReward(name: String, goldCost: Int) {
    
    }
    
    func purchaseReward(rewardID: UUID, currentGold: Int) -> Bool {
        return false
    }
}
