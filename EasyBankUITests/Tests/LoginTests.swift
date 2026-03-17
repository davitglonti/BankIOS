//
//  LoginTests.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import XCTest

class LoginTests: XCTestCase {
    
    let app = XCUIApplication()
    let loginSteps = LoginSteps()
    
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app.launch()
    }
    
    func testValidateIncorrectEmailFormat() {
        loginSteps.clickLoginButton()
        loginSteps.enterCredentials(email: TestData.invalidEmail, pass: TestData.validPassword)
        loginSteps.clickSubmitButton()
        
        loginSteps.verifyErrorMessage(expectedText: TestData.badEmail)
        
    }
    
  
    func testValidateWeakPassword() {
        loginSteps.clickLoginButton()
        loginSteps.enterCredentials(email:TestData.validEmail,pass:TestData.weakPassword)
        loginSteps.clickSubmitButton()
        
        loginSteps.verifyErrorMessage(expectedText: TestData.errorMessage)
    }
}
