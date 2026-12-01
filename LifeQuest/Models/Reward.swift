//
//  Reward.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/4/26.
//

import Foundation

struct Reward: Identifiable, Codable, Equatable, Sendable {
    let id:  UUID
    var title: String
    var goldCost: Int
    
    init(id: UUID = UUID(),
         title: String,
         goldCost: Int){
        self.id = id
        self.title = title
        self.goldCost = goldCost
    }
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case title = "title"
        case goldCost = "goldCost"
    }
    
    
<<<<<<< HEAD
=======
}

extension Reward {
    static var mockReward: Reward{
        Reward(title: "Test", goldCost: 50)
    }
>>>>>>> lab_9_UI_Testing
}
