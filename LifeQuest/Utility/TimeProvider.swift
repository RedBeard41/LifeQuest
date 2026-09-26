//
//  TimeProvider.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/26/26.
//

import Foundation

protocol TimeProvider: Sendable {
    var now: Date { get }
}

struct SystemClock: TimeProvider {
    var now: Date {
        Date()
    }
}

class FakeClock: TimeProvider {
    var now: Date
    
    init(currentDate: Date) {
        self.now = currentDate
    }
}
