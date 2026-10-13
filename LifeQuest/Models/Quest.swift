//
//  Quest.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/4/26.
//

import Foundation

enum QuestStatus: String, Equatable, Sendable {
    case active, completed, expired, abandoned, upcoming
}

enum SyncStatus: Equatable, Sendable {
    case synced
    case pending
}
struct Quest: Identifiable, Equatable, Sendable {
    let id = UUID()
    var title: String
    var categories: [StatCategory]
    var difficultyMultiplier: Double
    var frequency: QuestFrequency
    var status: QuestStatus = .active
    
    
    var earnedXP: Int = 0
    var earnedGold: Int = 0
    var earnedStat: Int = 0
    
    var startDate: Date? = nil
    var endDate: Date? = nil
    var streak: Int? = nil
    
    var syncStatus: SyncStatus = .pending
}
