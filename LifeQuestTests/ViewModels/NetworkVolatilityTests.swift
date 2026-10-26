//
//  NetworkVolatilityTests.swift
//  LifeQuestTests
//
//  Created by Gabes mac on 10/12/26.
//

import Testing
import Foundation
@testable import LifeQuest

@MainActor
@Suite("Network Tests", .serialized)
struct NetworkVolatilityTests {
    
    let fakeClock: FakeClock
    let sut: QuestViewModel
    
    init(){
        fakeClock = FakeClock(currentDate: Date.testEpoch)
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let hijackedSession = URLSession(configuration: config)
        sut = QuestViewModel(clock: fakeClock, session: hijackedSession)
        
        
        
    }

    @Test("Gracefully handles 500 Internal Server Error")
    func testSync_Returns500_MaintainsPendingStatus() async {
        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(
                url: request.url!,
                statusCode: 500,
                httpVersion: nil,
                headerFields: nil)!
            return (response, nil)
            
        }
        sut.createNewQuest(title: "Test Quests", categories: [.strength], difficulty: 2.0, frequency: .oneOff)
        
        await sut.syncPendingQuests()
        #expect(sut.activeQuests.first?.syncStatus == SyncStatus.pending)
        }
    
    @Test("Updates Sync status to synced after successfull sync")
    func testSync_Returns200_UpdatesStatusToSynced() async {
        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(
                url: request.url!,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil)!
            return (response, nil)
            
        }
        sut.createNewQuest(title: "Test Quests", categories: [.strength], difficulty: 2.0, frequency: .oneOff)
        
        await sut.syncPendingQuests()
        #expect(sut.activeQuests.first?.syncStatus == SyncStatus.synced)
        }
    
    @Test("Maintains sync status as pending with Network Timeout")
    func testSync_NetworkTimeout_MaintainsPendingStatus() async {
        MockURLProtocol.requestHandler = { request in
            throw URLError(.timedOut)
            
        }
        sut.createNewQuest(title: "Test Quests", categories: [.strength], difficulty: 2.0, frequency: .oneOff)
        
        await sut.syncPendingQuests()
        #expect(sut.activeQuests.first?.syncStatus == SyncStatus.pending)
        }
    
    
    

}
