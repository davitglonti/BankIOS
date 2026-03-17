//
//  RegisterSteps.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import XCTest

class RegisterSteps {
    let registerPage = RegisterPage()
    
    
    func clickRegisterMenu() {
        registerPage.registerMenuButton.tap()
    }
    
   
    func enterRegistrationData(email: String, pass: String) {
        registerPage.emailField.tap()
        registerPage.emailField.typeText(email)
        
        registerPage.passwordField.tap()
        registerPage.passwordField.typeText(pass) 
        
        registerPage.repeatPasswordField.tap()
        registerPage.repeatPasswordField.typeText(pass)
    }
    
    func clickSubmitButton() {
        registerPage.submitRegisterButton.tap()
    }
    func handlePermissionErrorAndGoToSignIn() {
    
        if registerPage.permissionErrorText.waitForExistence(timeout: 5.0) {
            
            registerPage.signInButton.tap()
        } else {
            print("error txt not found")
        }
    }
}
