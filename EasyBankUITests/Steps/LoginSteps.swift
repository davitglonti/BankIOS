//
//  LoginSteps.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import XCTest

class LoginSteps {
    let loginPage = LoginPage()
    
    func clickLoginButton() {
        loginPage.loginButton.tap()
    }
    
    func enterCredentials(email: String, pass: String) {
       
        loginPage.emailField.tap()
        loginPage.emailField.typeText(email)
        
        loginPage.passwordField.tap()
        loginPage.passwordField.typeText(pass)
    }
    
    func clickSubmitButton() {
        loginPage.submitButton.tap()
    }
    
    
    func verifyErrorMessage(expectedText: String) {
        let errorLabel = loginPage.getErrorLabel(text: expectedText)
        XCTAssertTrue(errorLabel.waitForExistence(timeout: 5.0), "error '\(expectedText)' did not appear on the screen")
    }
}
