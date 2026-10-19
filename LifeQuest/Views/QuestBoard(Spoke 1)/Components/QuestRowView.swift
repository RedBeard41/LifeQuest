//
//  QuestRowView.swift
//  LifeQuest
//
//  Created by Gabes mac on 10/18/26.
//

import SwiftUI

struct QuestRowView: View {
    let quest: Quest
    @EnvironmentObject var questVm: QuestViewModel
    
    var body: some View {
        HStack{
            VStack(alignment: .leading, .spacing: 4){
                Text(quest.title)
                    .font(.headline)
                
                HStack{
                    Text(quest.frequency.rawValue.capitalized)
                        .font(.caption)
                        .padding(4)
                        .background(Color.blue.opactity(0.2))
                        .cornerRadius(4)
                    
                    Text("Streak: \(quest.streak)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        
                }
            }
            
            Spacer()
            
            switch quest.status {
            case .active:
                Button("Complete"){
                    withAnimation{
                        _ = questVm.completeQuest(questID: quest.id)
                    }
                } label: {
                    Image(systemName: "checkmark.circle.fill")
                        .resizable()
                        .frame(width: 28, height: 28)
                        .foregroundColor(.green)
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("Complete Quest_\(quest.title)")
            case .upcoming:
                Text("Completed")
                    .foregroundColor(.green)
            }
        }
    }
}

#Preview {
    QuestRowView()
}
