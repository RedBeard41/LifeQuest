//
//  ShopPage.swift
//  LifeQuest
//
//  Created by Gabes mac on 11/16/26.
//

import XCTest

struct ShopPage{
    let app: XCUIApplication
    
    //MARK: - Locators
    var navigationTitle: XCUIElement {
        app.navigationBars["Reward Shop"]
    }
    
    var addRewardButton: XCUIElement {
        app.buttons["AddRewardButton"]
    }
    
    var availableGoldLabel: XCUIElement {
        app.staticTexts.containing(NSPredicate(format: "label BEGINSWITH 'Available Gold:'")).firstMatch
    }
    
    var insufficientGoldAlertOKButton: XCUIElement {
        app.buttons["InsufficientGoldOKButton"]
    }
    
    //Dynamic Locator
    func buyButton(forReward title: String)-> XCUIElement {
        app.buttons["BuyButton_\(title)"]
    }
    
    //MARK: - Actions
    func tapAddReward() -> AddRewardPage {
        addRewardButton.tap()
        return AddRewardPage(app: app)
    }
    
    @discardableResult
    func tapBuy(forReward title: String)->ShopPage{
        let button = buyButton(forReward: title)
        button.tap()
        return self
    }
    
    @discardableResult
    func tapInsufficientGoldOK() -> ShopPage{
        insufficientGoldAlertOKButton.firstMatch.tap()
        return self
    }
    
    @discardableResult
    func tapBackToDashboard() -> DashboardPage {
        app.navigationBars.buttons.element(boundBy: 0).tap()
        return DashboardPage(app: app)
    }
}
