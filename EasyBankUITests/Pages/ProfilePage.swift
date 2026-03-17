//
//  ProfilePage.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import XCTest

class ProfilePage {
    let app = XCUIApplication()
    var profileTitle: XCUIElement { app.staticTexts["Home"] }
    
    var logoutButton: XCUIElement {
        app.navigationBars["Home"].children(matching: .button).element
    }
    var confirmLogoutButton: XCUIElement { app.alerts.buttons["Yes"] }
}
