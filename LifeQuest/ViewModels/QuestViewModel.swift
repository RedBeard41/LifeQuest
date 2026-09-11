//
//  QuestViewModel.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/4/26.
//

import Foundation
import Combine

class QuestViewModel: ObservableObject {
    
    @Published var activeQuests: [Quest] = []
    
    func createNewQuest(title: String, categories: [StatCategory], difficulty: Double, frequency: QuestFrequency){
        let difficulty = min(max(difficulty, 1.0), 5.0)
        
        let quest = Quest(title: title, categories: categories, difficultyMultiplier: difficulty, frequency: frequency)
        activeQuests.append(quest)
        
    }
    
    func completeQuest(questID: UUID) ->Quest?{
        return nil
    }
}
