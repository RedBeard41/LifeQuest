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
        
    }
    
    func completeQuest(questID: UUID) ->Quest?{
        return nil
    }
}
