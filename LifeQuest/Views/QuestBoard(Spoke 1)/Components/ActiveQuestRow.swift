//
//  ActiveQuestRow.swift
//  LifeQuest
//
//  Created by Gabes mac on 10/26/26.
//

import SwiftUI

struct ActiveQuestRow: View {
    
    let quest: Quest
    
    var body: some View {
        VStack(alignment: .leading){
            QuestRowBaseInfo(quest: quest)
            
            HStack{
                
                ChangeDateButton(questTitle: quest.title) {}
                
                Spacer()
                
                Button("Complete"){
                    
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                .accessibilityIdentifier("CompleteButton_\(quest.title)")
                
            }
            .padding(.top, 4)
        }
    }
}

#Preview {
    ActiveQuestRow(quest: .dailyMock)
        .padding()
}
