//
//  ChangeDatePage.swift
//  LifeQuest
//
//  Created by Gabes mac on 11/16/26.
//

import XCTest

struct ChangeDatePage {
    let app: XCUIApplication
    
    //MARK: - Locators
    var hasStartDateToggle: XCUIElement {
        app.switches["hasStartDateToggle"]
    }
    
    var startDatePicker: XCUIElement {
        app.datePickers["StartDatePicker"]
    }
    
    var hasEndDateToggle: XCUIElement {
        app.switches["hasEndDateToggle"]
    }
    
    var endDatePicker: XCUIElement {
        app.datePickers["EndDatePicker"]
    }
    
    var saveButton: XCUIElement {
        app.buttons["SaveChangeDateButton"]
    }
    
    var cancelButton: XCUIElement {
        app.buttons["CancelChangeDateButton"]
    }
    
    //MARK: - Actions
    func tapSave(){
        saveButton.tap()
    }
    
    func tapCancel(){
        cancelButton.tap()
    }
}
