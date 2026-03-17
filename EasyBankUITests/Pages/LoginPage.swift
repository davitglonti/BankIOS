//
//  LoginPage.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import XCTest

class LoginPage {
    let app = XCUIApplication()
    
    var loginButton: XCUIElement { app.buttons["Log In"] }
    
    var emailField: XCUIElement { app.textFields["Your Email"] }
    var passwordField: XCUIElement { app.secureTextFields["Password"] }
    
    var submitButton: XCUIElement { app.buttons["Log In"] }
    
    func getErrorLabel(text: String) -> XCUIElement {
        return app.staticTexts[text]
    }
}
