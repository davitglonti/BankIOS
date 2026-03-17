//
//  RegisterPage.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//
import XCTest

class RegisterPage {
    let app = XCUIApplication()
    
  
    var registerMenuButton: XCUIElement { app.buttons["Register"] }
    
    var emailField: XCUIElement { app.textFields["Your Email"] }
    var passwordField: XCUIElement { app.secureTextFields["Password"] }
    var repeatPasswordField: XCUIElement { app.secureTextFields["Repeat Password"] }
    
   
    var submitRegisterButton: XCUIElement { app.buttons["Register"] }
    

    var permissionErrorText: XCUIElement {
        return app.staticTexts["Missing or insufficient permissions."]
    }

    var signInButton: XCUIElement {
        return app.buttons["Sign In"]
      
    }
}
