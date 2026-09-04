//
//  Quest.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/4/26.
//

import Foundation

struct Quest: Identifiable {
    let id = UUID()
    var title: String
    var category: StatCategory
    var difficultyMultiplier: Double
    var frequency: QuestFrequency
    var isCompleted: Bool = false
    
}
