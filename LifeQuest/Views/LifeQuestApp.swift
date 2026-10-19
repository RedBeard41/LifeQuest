//
//  LifeQuestApp.swift
//  LifeQuest
//
//  Created by Gabes mac on 10/18/26.
//

import SwiftUI

@main
struct LifeQuestApp: App {
    
    @StateObject private var characterVM = CharacterViewModel()
    @StateObject private var questVM = QuestViewModel()
    @StateObject private var shopVM = ShopViewModel()
    
    @Environment(\.scenePhase) private var scenePhase
    
    var body: some Scene {
        WindowGroup {
            DashboardView()
                .environmentObject(characterVM)
                .environmentObject(questVM)
                .environmentObject(shopVM)
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            switch newPhase {
            case .active:
//                evaluate time passage and deduct stats
                break
                
            case .background:
//                save to json
                break
            case .inactive:
                break
            @unknown default:
                break
                
            }
        }
    }
}
        
        
