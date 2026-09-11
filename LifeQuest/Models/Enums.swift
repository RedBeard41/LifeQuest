//
//  Enums.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/2/26.
//

import Foundation

enum StatCategory: Equatable, Sendable {
    case intelligence
    case strength
    case focus
    case charisma
}

enum QuestFrequency: Equatable, Sendable {
    case oneOff, daily, weekly
}

