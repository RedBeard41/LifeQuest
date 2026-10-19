//
//  Character.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/2/26.
//

import Foundation
struct Character: Codable, Equatable, Sendable {
    var level: Int = 1
    var currentXp: Int = 0
    var gold: Int = 0
    
    var intelligence: Int = 0
    var strength: Int = 0
    var charisma: Int = 0
    var focus: Int = 0
    
    init(level: Int = 1,
         currentXp: Int = 0,
         gold: Int = 0,
         intelligence: Int = 0,
         strength: Int = 0,
         charisma: Int = 0,
         focus: Int = 0){
        
        self.level = level
        self.currentXp = currentXp
        self.gold = gold
        self.intelligence = intelligence
        self.strength = strength
        self.charisma = charisma
        self.focus = focus
    }
    
    enum CodingKeys: String, CodingKey {
        case level = "level"
        case currentXp = "currentXp"
        case gold = "gold"
        case intelligence = "intelligence"
        case strength = "strength"
        case charisma = "charisma"
        case focus = "focus"
    }
}
