//
//  CharacterViewModel.swift
//  LifeQuest
//
//  Created by Gabes mac on 9/4/26.
//

import Foundation
import Combine

class CharacterViewModel: ObservableObject {
    
    @Published var character: Character
    let xpThreshold: Int = 1000
    
    private let persistenceManager = LocalPersistenceManager()
    private let saveURL: URL
    
    init(saveURL: URL? = nil){
        if let customURL = saveURL {
            self.saveURL = customURL
        } else {
            self.saveURL = LocalPersistenceManager.documentsURL(for: "character.json")
        }
        
        character = Character()
        
        loadData()
<<<<<<< HEAD
=======
        
        print("CharacterVM Initialized")
>>>>>>> lab_9_UI_Testing
    }
    
    func saveData(){
        do {
            try persistenceManager.save(character, to: saveURL)
        } catch {
            print("Failed to save character data \(error.localizedDescription)")
        }
    }
    
    func loadData(){
        do {
            character = try persistenceManager.load(from: saveURL)
        } catch {
            print("No character data found, starting with default")
        }
    }

    func gainXp(amount: Int) {
        var amount = amount
        amount = max(0,amount)
        
        character.currentXp += amount
        
        checkLevelUp()
    }
    
    func checkLevelUp() {
        while character.currentXp >= xpThreshold {
            character.level += 1
            character.currentXp -= xpThreshold
        }
        
    }
    
    func addStat(category: StatCategory, amount: Int){
        var amount = amount
        let maxCap: Int = 99
        
        amount = max(0,amount)
        
        switch category {
        case .strength:
            character.strength = min(character.strength + amount, maxCap)
            break
        case .intelligence:
            character.intelligence = min(character.intelligence + amount, maxCap)
            break
        case .charisma:
            character.charisma = min(character.charisma + amount, maxCap)
            break
        case .focus:
            character.focus += min(character.focus + amount, maxCap)
            break
        }
        
    }
    
    func deductStat(category: StatCategory, amount: Int){
        
        var amount = amount
        
        amount = max(0,amount)
        
        switch category {
        case .strength:
            character.strength = max(0,character.strength - amount)
            break
        case .intelligence:
            character.intelligence = max(0,character.intelligence - amount)
            break
        case .charisma:
            character.charisma = max(0,character.charisma - amount)
            break
        case .focus:
            character.focus = max(0,character.focus - amount)
            break
        }
    }
    
    func addGold(amount: Int){
        var amount = amount
        amount = max(0,amount)
        
        let maxCap = 99999
        character.gold = min(character.gold + amount, maxCap)
    }
    
    func deductGold(amount: Int){
        var amount = amount
        amount = max(0,amount)
        
        
        character.gold = max(character.gold - amount,0)
    }
    
    func applyDrain(XPAmount: Int){
        character.currentXp -= XPAmount
        
        if character.currentXp < 0 {
            character.currentXp = 0
        }
    }
    
   
}

