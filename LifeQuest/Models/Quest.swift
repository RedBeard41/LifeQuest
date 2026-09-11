//
//  Quest.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/4/26.
//

import Foundation

struct Quest: Identifiable, Equatable, Sendable {
    let id = UUID()
    var title: String
    var categories: [StatCategory]
    var difficultyMultiplier: Double
    var frequency: QuestFrequency
    var isCompleted: Bool = false
    
    var earnedXP: Int = 0
    var earnedGold: Int = 0
    var earnedStat: Int = 0
    
}
