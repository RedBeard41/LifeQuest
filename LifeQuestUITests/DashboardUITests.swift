//
//  DashboardUITests.swift
//  LifeQuest
//
//  Created by Gabes mac on 11/23/26.
//

import XCTest

final class DashboardUITests: XCTestCase {
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments.append("-UITest_DefaultState")
        app.launch()
    }
    
    override func tearDownWithError() throws {
        app = nil
    }
    
    
}
