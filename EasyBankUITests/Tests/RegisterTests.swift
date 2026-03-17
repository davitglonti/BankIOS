//
//  RegisterTests.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import XCTest

class RegisterTests: XCTestCase {
    
    let app = XCUIApplication()
    let registerSteps = RegisterSteps()
    let loginSteps = LoginSteps()
    
    let profileSteps = ProfileSteps()
  
    func testOnlyRegistrationFlow() {
       
        registerSteps.clickRegisterMenu()
        
        let uniqueEmail = TestData.uniqueEmail
        let pass = TestData.validPassword
        registerSteps.enterRegistrationData(email: uniqueEmail, pass: pass)
        
        registerSteps.clickSubmitButton()
        registerSteps.handlePermissionErrorAndGoToSignIn()
        
        loginSteps.enterCredentials(email: uniqueEmail, pass: pass)
        loginSteps.clickSubmitButton()
    
        
    }
}
