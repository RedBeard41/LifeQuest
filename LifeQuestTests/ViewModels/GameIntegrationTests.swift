//
//  GameIntegrationTests.swift
//  LifeQuestTests
//
//  Created by Gabes mac on 9/10/26.
//

import Testing
@testable import LifeQuest

struct GameIntegrationTests {

    @Test("Integrate quest completion with Character's XP, Gold, and stats", arguments:
    [
        (1.0, QuestFrequency.oneOff, [StatCategory.strength], 1, 100, 10, 10),
        (2.0, QuestFrequency.daily, [StatCategory.strength, StatCategory.focus], 1, 300, 30, 15),
        (5.0, QuestFrequency.weekly, [StatCategory.strength, StatCategory.focus, StatCategory.intelligence,StatCategory.charisma], 2, 0, 100, 25)
        
    ])
    func testQuestCompletion_AwardsCharacterXPGoldAndStats(difficulty: Double, frequency: QuestFrequency, categories: [StatCategory], expectedLevel: Int, expectedXP: Int, expectedGold: Int, expectedStat: Int){
        let characterVM = CharacterViewModel()
        let questVM = QuestViewModel()
        questVM.createNewQuest(title: "Test Quest", categories: categories, difficulty: difficulty, frequency: frequency)
        let quest = questVM.activeQuests.first!
        
        _ = questVM.completeQuest(questID: quest.id)
        characterVM.gainXp(amount: quest.earnedXP)
        for category in quest.categories {
            characterVM.addStat(category: category, amount: quest.earnedStat)
        }
        characterVM.addGold(amount: quest.earnedGold)
        
        #expect(characterVM.character.currentXp == expectedXP)
        #expect(characterVM.character.level == expectedLevel)
        #expect(characterVM.character.gold == expectedGold)
        for category in quest.categories {
            switch category {
            case .strength:
                #expect(characterVM.character.strength == expectedStat)
            case .focus:
                #expect(characterVM.character.focus == expectedStat)
            case .intelligence:
                #expect(characterVM.character.intelligence == expectedStat)
            case .charisma:
                #expect(characterVM.character.charisma == expectedStat)
            }
        
        }
    }
    

}
