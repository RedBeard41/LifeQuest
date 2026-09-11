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
        var goldCost = goldCost
        if goldCost < 0 { goldCost = 0 }
        if !availableRewards.contains(where: { $0.title == name })
        {
            let newReward = Reward(title: name, goldCost: goldCost)
            availableRewards.append(newReward)
        }
            
        
    }
    
    func purchaseReward(rewardID: UUID, currentGold: Int) -> Bool {
        let reward = availableRewards.first(where: { $0.id == rewardID })
        if let reward, currentGold >= reward.goldCost {
            availableRewards.removeAll(where: { $0.id == rewardID })
            return true
        }
        return false
    }
}
