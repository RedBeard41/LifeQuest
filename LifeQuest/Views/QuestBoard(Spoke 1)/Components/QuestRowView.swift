//
//  QuestRowView.swift
//  LifeQuest
//
//  Created by Gabes mac on 10/26/26.
//

import SwiftUI

struct QuestRowView: View {
    let quest: Quest
    
    var body: some View {
        switch quest.status {
        case .active:
            ActiveQuestRow(quest: quest)
        case .upcoming:
            UpcomingQuestRow(quest: quest)
        case .completed:
            CompletedQuestRow(quest: quest)
        case .abandoned, .expired:
            AbandonedQuestRow(quest: quest)
        }
    }
}

#Preview {
    
}
