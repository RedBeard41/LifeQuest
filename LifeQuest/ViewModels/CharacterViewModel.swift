//
//  CharacterViewModel.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/4/26.
//

import Foundation
import Combine

class CharacterViewModel: ObservableObject {
    
    @Published var character = Character()
    

    func gainXp(amount: Int) {
    
    }
    
    func checkLevelUp() {
        
    }
    
    func addStat(category: StatCategory, amount: Int){
        
    }
    
    func deductStat(category: StatCategory, amount: Int){
        
    }
    
   
}

