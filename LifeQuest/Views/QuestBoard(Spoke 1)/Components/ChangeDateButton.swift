//
//  ChangeDateButton.swift
//  LifeQuest
//
//  Created by Gabes mac on 10/26/26.
//

import SwiftUI

struct ChangeDateButton: View {
    
    let questTitle: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action){
            Label("Change Date", systemImage: "calendar.badge.clock")
        }
        .buttonStyle(.bordered)
        .tint(.blue)
        .accessibilityIdentifier("ChangeDateButton_\(questTitle)")
    }
}

#Preview {
    
    ChangeDateButton(questTitle: "Test", action: {} )
        .padding()
}
