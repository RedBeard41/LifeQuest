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

<<<<<<< HEAD
enum StatCategory: String, Codable {
=======
enum StatCategory: String, Codable, CaseIterable {
>>>>>>> lab_9_UI_Testing
    case intelligence
    case strength
    case focus
    case charisma
}

<<<<<<< HEAD
enum QuestFrequency: String, Codable {
=======
enum QuestFrequency: String, Codable, CaseIterable {
>>>>>>> lab_9_UI_Testing
    case oneOff, daily, weekly
}

