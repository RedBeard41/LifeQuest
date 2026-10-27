//
//  UpcomingQuestRow.swift
//  LifeQuest
//
//  Created by Gabes mac on 10/26/26.
//

import SwiftUI

struct UpcomingQuestRow: View {
    
    let quest: Quest
    
    var body: some View {
        VStack(alignment: .leading){
            QuestRowBaseInfo(quest: quest)
            
            HStack{
                ChangeDateButton(questTitle: quest.title){}
                Spacer()
            }
            .padding(.top, 4)
        }
    }
}

#Preview {
    UpcomingQuestRow(quest: .dailyUpcomingMock)
        .padding()
}
