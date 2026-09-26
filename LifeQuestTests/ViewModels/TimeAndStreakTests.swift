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

}
