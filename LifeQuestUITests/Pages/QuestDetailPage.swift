//
//  QuestDetailPage.swift
//  LifeQuest
//
//  Created by Gabes mac on 11/16/26.
//

import XCTest

struct QuestDetailPage {
    let app: XCUIApplication
    
    //MARK: - Locators
    var closeButton: XCUIElement {
        app.buttons["CloseQuestDetailButton"]
    }
    
    //MARK: - Actions
    @discardableResult
    func tapClose() -> QuestBoardPage {
        closeButton.tap()
        return QuestBoardPage(app: app)
    }
}
