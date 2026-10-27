//
//  QuestRowBaseInfo.swift
//  LifeQuest
//
//  Created by Gabes mac on 10/26/26.
//

import SwiftUI

struct QuestRowBaseInfo: View {
    
    let quest: Quest
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4){
            Text(quest.title)
                .font(.headline)
            
            HStack{
                Text(quest.frequency.rawValue.capitalized)
                    .font(.caption)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.blue.opacity(0.2))
                    .cornerRadius(4)
                
                if let streak = quest.streak {
                    Text("Streak: \(streak)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

#Preview {
    
    QuestRowBaseInfo(quest: .dailyMock)
    QuestRowBaseInfo(quest: .dailyMock)
    QuestRowBaseInfo(quest: .oneOffMock)
}
