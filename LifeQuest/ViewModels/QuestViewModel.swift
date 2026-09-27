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
    let clock: TimeProvider
    
    init(clock: TimeProvider = SystemClock()){
        self.clock = clock
    }
    
    
    func createNewQuest(title: String, categories: [StatCategory], difficulty: Double, frequency: QuestFrequency, startDate: Date? = nil, endDate: Date? = nil){
        if !activeQuests.contains(where: { $0.title == title }) {
            let difficulty = clampDifficulty(difficulty)
            
            let baseXP = 100
            let earnedXP: Int = calculateDynamicXP(difficulty: difficulty, frequency: frequency, baseXP: baseXP)
            let earnedGold: Int = Int(earnedXP/10)
            let statPool = earnedXP / 100
            let earnedStat: Int = categories.isEmpty ? 0 : max((statPool/categories.count), 1)
            let status = calculateQuestStatus(startDate: startDate)
            let quest = Quest(title: title, categories: categories, difficultyMultiplier: difficulty, frequency: frequency, status: status, earnedXP: earnedXP, earnedGold: earnedGold, earnedStat: earnedStat)
            activeQuests.append(quest)
           _ = updateQuestDates(questID: quest.id, startDate: startDate, endDate: endDate)
        }
        
    }
    
    func determineStreakState(frequency: QuestFrequency, start: Date?, end: Date?, currentStreak: Int?) -> Int?{
        
        if frequency != .oneOff && (start != nil || end != nil) {
             return currentStreak ?? 0
        }
        else {
            return nil
        }
    }
    
    func calculateQuestStatus(startDate: Date?) -> QuestStatus {
        if let startDate = startDate, self.clock.now < startDate {
            return .upcoming
        }
        return .active
        
        
        
    }
    
    func updateQuestDates(questID: UUID, startDate: Date? = nil, endDate: Date? = nil) -> Bool{
        guard let index = activeQuests.firstIndex(where: { $0.id == questID }) else { return false}
        let quest = activeQuests[index]
        
        var proposedStart = startDate ?? quest.startDate
        let proposedEnd = endDate ?? quest.endDate
        
        if proposedStart == nil && proposedEnd != nil {
            proposedStart = self.clock.now
        }
        
        
        guard validateQuestDates(frequency: quest.frequency, start: proposedStart, end: proposedEnd, now: self.clock.now)
        else { return false }
        
        activeQuests[index].startDate = proposedStart
        activeQuests[index].endDate = proposedEnd
        
        activeQuests[index].status = calculateQuestStatus(startDate: proposedStart)
        activeQuests[index].streak = determineStreakState(frequency: quest.frequency, start: proposedStart, end: proposedEnd, currentStreak: quest.streak
        )
        
        
        return true
        
    }
    
    func validateQuestDates(frequency: QuestFrequency, start: Date?, end: Date?, now: Date) -> Bool{
        if let start = start, start < now { return false}
        if let end = end, end < now {return false}
        
        if let start = start, let end = end {
            if end < start {return false}
            
            let duration = end.timeIntervalSince(start)
            
            switch frequency {
            case .daily:
                return duration >= 86_400
            case .weekly:
                return duration >= 604_800
            case .oneOff:
                return true
            }
        }
        return true
        
        
    }
    
    func evaluateTimePassage(){
        for index in activeQuests.indices {
            if let start = activeQuests[index].startDate,
                start <= self.clock.now {
                activeQuests[index].status = .active
            }
            if let end = activeQuests[index].endDate,
               end < self.clock.now {
                activeQuests[index].status = .expired
            }
        }
    }
    
    func completeQuest(questID: UUID) ->Quest?{
        guard let index = activeQuests.firstIndex(where: {$0.id == questID}),
              activeQuests[index].status == .active else {
            return nil
        }
        
        var completedQuest = activeQuests.remove(at: index)
        completedQuest.status = .completed
        return completedQuest
    }
    
    private func clampDifficulty(_ difficulty: Double) -> Double {
        return min(max(difficulty, 1.0), 5.0)
    }
    
    private func calculateDynamicXP(difficulty: Double, frequency: QuestFrequency, baseXP: Int) -> Int{
        
        let frequencyMultiplier: Double = switch frequency {
        case .daily:
            1.5
        case .weekly:
            2.0
        case .oneOff:
            1.0
        }
        
        return Int(Double(baseXP) * difficulty * frequencyMultiplier)
        
    }
}
