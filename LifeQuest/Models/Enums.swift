//
//  Enums.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/2/26.
//

import Foundation

enum QuestStatus: String, Equatable, Sendable, Codable {
    case active, completed, expired, abandoned, upcoming
}

enum SyncStatus: String, Equatable, Sendable, Codable {
    case synced
    case pending
}


enum StatCategory: String, Codable, CaseIterable {

    case intelligence
    case strength
    case focus
    case charisma
}


enum QuestFrequency: String, Codable, CaseIterable {

    case oneOff, daily, weekly
}

