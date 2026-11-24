//
//  DashboardPage.swift
//  LifeQuest
//
//  Created by Gabes mac on 11/16/26.
//

import XCTest

struct DashboardPage {
    let app: XCUIApplication
    
    //MARK: - Locators
    
    var questBoardButton: XCUIElement {
        app.buttons["QuestBoardViewButton"]
    }
    
    var shopButton: XCUIElement {
        app.buttons["ShopViewButton"]
    }
    
    //Stat Meters
    var xpMeter: XCUIElement {
        app.staticTexts["XPMeter"]
    }
    
    var strengthMeter: XCUIElement {
        app.staticTexts["StrengthMeter"]
    }
    
    var focusMeter: XCUIElement {
        app.staticTexts["FocusMeter"]
    }
    
    var intelligenceMeter: XCUIElement {
        app.staticTexts["IntelligenceMeter"]
    }
    
    var charismaMeter: XCUIElement {
        app.staticTexts["CharismaMeter"]
    }
    
    //Base Stats
    var levelLabel: XCUIElement {
        app.staticTexts.containing(NSPredicate(format: "label BEGINSWITH 'Level:'")).firstMatch
    }
    
    var goldLabel: XCUIElement {
        app.staticTexts.containing(NSPredicate(format: "label BEGINSWITH 'Gold:'")).firstMatch
    }
    
    //MARK: - Actions
    @discardableResult
    func navigateToQuestBoard() -> QuestBoardPage {
        questBoardButton.tap()
        return QuestBoardPage(app: app)
    }
    
    @discardableResult
    func navigateToShop() -> ShopPage {
        shopButton.tap()
        return ShopPage(app: app)
    }
    
    
}

