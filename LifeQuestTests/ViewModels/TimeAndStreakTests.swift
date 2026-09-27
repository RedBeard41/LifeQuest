//
//  TimeAndStreakTests.swift
//  LifeQuestTests
//
//  Created by Gabes mac on 9/26/26.
//

import Testing
import Foundation
@testable import LifeQuest

struct TimeAndStreakTests {

    let fakeClock: FakeClock
    let sut: QuestViewModel
    
    init(){
        fakeClock = FakeClock(currentDate: Date.testEpoch)
        sut = QuestViewModel(clock: fakeClock)
    }
    
    @Test("Ensure Fake Clock is working", arguments:
            [
                (0,23,82800.0),
                (1,0,86400.0),
                (1,1,90000.0)
            ])
    func testDeterministicDateHelper_CalculatesAccurateOffsets(dayOffset: Int, hourOffset: Int, expectSecondsFromNow: Double){
        let testDate = Date.testDate(dayOffset: dayOffset, hourOffset: hourOffset)
        #expect(testDate.timeIntervalSince(fakeClock.now) == expectSecondsFromNow)
    }
    
    @Test("Creating a quest with an end date auto creates start date", arguments:
    [
        (nil,Date.testDate(dayOffset: 5),Date.testEpoch),
        (Date.testDate(dayOffset: 2),Date.testDate(dayOffset: 5),Date.testDate(dayOffset: 2))
    ])
    func testCreateQuest_DefaultsStartDateIfOnlyEndDateProvided(startDate: Date?, endDate: Date, expectedStartDate: Date){
        sut.createNewQuest(title: "Test Quests", categories: [.strength], difficulty: 2.0, frequency: .oneOff, startDate: startDate, endDate: endDate )
        
        let quest = sut.activeQuests.first!
        #expect(quest.startDate == expectedStartDate)
        
        
    }
    
    @Test("Create Quest assigns initial Status based on start Date", arguments: [
        (Date.testDate(dayOffset: 1), QuestStatus.upcoming),
        (Date.testDate(dayOffset: 0, hourOffset: 0), QuestStatus.active),
        (nil, QuestStatus.active)
    ])
    func testCreateQuest_AssignsInitialStatusBasedOnStartDate(startDate: Date?, expectedStatus: QuestStatus) throws {
        sut.createNewQuest(title: "Test Quests", categories: [.strength], difficulty: 2.0, frequency: .oneOff, startDate: startDate, endDate: nil )
        
        let quest = try #require(sut.activeQuests.first, "Quest should have been created but was not")
        #expect(quest.status == expectedStatus)
        
    }
    
    @Test("Updating quest dates validates start and end boundaries", arguments: [
        (QuestFrequency.daily,
         Date.testDate(dayOffset: 0, hourOffset: -1),
         Date.testDate(dayOffset: 5), false),
        (QuestFrequency.daily,
         Date.testDate(dayOffset: 0, hourOffset: 0),
         Date.testDate(dayOffset: 5), true),
        (QuestFrequency.daily,
         Date.testDate(dayOffset: 1),
         Date.testDate(dayOffset: 1, hourOffset: 23), false),
        (QuestFrequency.daily,
         Date.testDate(dayOffset: 1),
         Date.testDate(dayOffset: 2, hourOffset: 0), true),
        (QuestFrequency.daily, Date.testDate(dayOffset: 1),
         Date.testDate(dayOffset: 2, hourOffset: 1), true),
        (QuestFrequency.weekly,
         Date.testDate(dayOffset: 1),
         Date.testDate(dayOffset: 7, hourOffset: 23), false),
        (QuestFrequency.weekly,
         Date.testDate(dayOffset: 1),
         Date.testDate(dayOffset: 8), true),
        (QuestFrequency.weekly,
        Date.testDate(dayOffset: 1),
        Date.testDate(dayOffset: 8, hourOffset: 1), true),
        (QuestFrequency.oneOff,
         Date.testDate(dayOffset: 1),
         Date.testDate(dayOffset: 1, hourOffset: 1), true),
        (QuestFrequency.oneOff,
         Date.testDate(dayOffset: 1),
        Date.testDate(dayOffset: 0, hourOffset: 23), false)
    ])
    func testUpdateQuestDates_ValidatesStartAndEndBoundaries(frequency: QuestFrequency, attemptedStart: Date, attemptedEnd: Date, expectedSuccess: Bool) {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: frequency)
        let quest = sut.activeQuests.first!
        
        let result = sut.updateQuestDates(questID: quest.id, startDate: attemptedStart, endDate: attemptedEnd)
        
        #expect(result == expectedSuccess)
        
    }
    
    @Test("Check Upcoming transitions to active", arguments: [
        (Date.testDate(dayOffset: 0, hourOffset: 23), QuestStatus.upcoming),
        (Date.testDate(dayOffset: 1, hourOffset: 0), QuestStatus.active),
        (Date.testDate(dayOffset: 1, hourOffset: 1), QuestStatus.active)
    ])
    func testEvaluateTimePassage_TransitionsUpcomingToActive(currentDate: Date, expectedStatus: QuestStatus) {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: .daily)
        let quest = sut.activeQuests.first!
        _ = sut.updateQuestDates(questID: quest.id, startDate: Date.testDate(dayOffset: 1))
        fakeClock.now = currentDate
        sut.evaluateTimePassage()
        
        let updateQuest = sut.activeQuests.first(where: { $0.id == quest.id })!
        #expect(updateQuest.status == expectedStatus)
        
    }
    
    @Test("Check active transitions to expired", arguments: [
        (nil, nil, QuestStatus.active),
        (Date.testDate(dayOffset: 0), nil, QuestStatus.active),
        (nil, Date.testDate(dayOffset: 5), QuestStatus.expired),
        (Date.testDate(dayOffset: 0), Date.testDate(dayOffset: 5), QuestStatus.expired)
    ])
    func testEvaluateTimePassage_MarkQuestsExpired(startDate: Date?, endDate: Date?, expectedStatus: QuestStatus) {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: .daily)
        let quest = sut.activeQuests.first!
        _ = sut.updateQuestDates(questID: quest.id, startDate: startDate, endDate: endDate)
        fakeClock.now = Date.testDate(dayOffset: 30)
        sut.evaluateTimePassage()
        let updateQuest = sut.activeQuests.first(where: { $0.id == quest.id })!
        #expect(updateQuest.status == expectedStatus)
        
    }
    
    @Test("Streak activates with a date provided", arguments: [
        (QuestFrequency.daily, nil, nil, nil),
        (QuestFrequency.daily, Date.testDate(dayOffset: 0), nil, 0),
        (QuestFrequency.daily, nil, Date.testDate(dayOffset: 5), 0),
        (QuestFrequency.oneOff, Date.testDate(dayOffset: 0), Date.testDate(dayOffset: 5), nil)
    ])
    func testStreak_ActivatesIfAnyDateProvided(frequency: QuestFrequency, startDate: Date?, endDate: Date?, expectedStreak: Int?) {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: frequency)
        let quest = sut.activeQuests.first!
        _ = sut.updateQuestDates(questID: quest.id, startDate: startDate, endDate: endDate)
        let updatedQuest = sut.activeQuests.first(where: { $0.id == quest.id })!
        #expect(updatedQuest.streak == expectedStreak)
    }
    
    @Test("Completing a reoccuring quest returns a completed and starts a new quest", arguments: [
        (QuestFrequency.daily, Date.testDate(dayOffset: 0), QuestStatus.completed, 1, Date.testDate(dayOffset: 1)),
        (QuestFrequency.weekly, Date.testDate(dayOffset: 0), QuestStatus.completed, 1, Date.testDate(dayOffset: 7)),
        (QuestFrequency.oneOff, Date.testDate(dayOffset: 0), QuestStatus.completed, 0, nil)
    ])
    func testCompleteQuest_SpawnsNewCycleAndUpdatesStatuses(
        frequency: QuestFrequency,
        startDate: Date,
        expectedFinalStatus: QuestStatus,
        expectedActiveQuests: Int,
        expectedNewStartDate: Date?
    ) {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: frequency, startDate: startDate)
        let initialQuest = sut.activeQuests.first!
        let completedQuest = sut.completeQuest(questID: initialQuest.id)
        
        let newQuest = sut.activeQuests.first!
        
        #expect(completedQuest?.status == expectedFinalStatus)
        #expect(sut.activeQuests.count == expectedActiveQuests)
        #expect(newQuest.startDate == expectedNewStartDate)
        
    }
    
    @Test("Miss a cycle streak drops to zero")
    func testEvaluateTimePassage_MissOneCycleResetsPositiveStreakToZero() {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: .daily, startDate: Date.testDate(dayOffset: 0))
        let index = sut.activeQuests.startIndex
        sut.activeQuests[index].streak = 5
        
        fakeClock.now = Date.testDate(dayOffset: 1, hourOffset: 1)
        
        sut.evaluateTimePassage()
            
        #expect(sut.activeQuests[index].streak == 0)
        
    }
    
    @Test("Miss multiple cycles streak drops to negative")
    func testEvaluateTimePassage_MissMultipleCyclesDecrmentStreak() {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: .daily, startDate: Date.testDate(dayOffset: 0))
        let index = sut.activeQuests.startIndex
        sut.activeQuests[index].streak = 5
        
        fakeClock.now = Date.testDate(dayOffset: 3)
        
        sut.evaluateTimePassage()
            
        #expect(sut.activeQuests[index].streak == -2)
        
    }
    
    @Test("Miss more than 10 cycles abandons quest")
    func testEvaluateTimePassage_AbandonsQuestAftertenMisses() {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: .daily, startDate: Date.testDate(dayOffset: 0))
        let index = sut.activeQuests.startIndex
        sut.activeQuests[index].streak = 0
        
        fakeClock.now = Date.testDate(dayOffset: 12)
        
        sut.evaluateTimePassage()
        let abandonedQuest = sut.activeQuests[index]
        #expect(abandonedQuest.streak == -12)
        #expect(abandonedQuest.status == .abandoned)
        
    }
    
    @Test("Quest expires regardless of streak")
    func testEvaluateTimePassage_ExpiresQuestWhenEndDatePassed() {
        sut.createNewQuest(title: "Test Quest", categories: [.strength], difficulty: 2.0, frequency: .daily, startDate: Date.testDate(dayOffset: 0), endDate: Date.testDate(dayOffset: 14))
        let index = sut.activeQuests.startIndex
        
        fakeClock.now = Date.testDate(dayOffset: 15)
        
        sut.evaluateTimePassage()
        let abandonedQuest = sut.activeQuests[index]s
        #expect(abandonedQuest.status == .expired)
        
    }
    

}
