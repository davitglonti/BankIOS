//
//  ProfileTests.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import XCTest

class ProfileTests: XCTestCase {
    
    let app = XCUIApplication()
    
    let profileSteps = ProfileSteps()
  
    func testLogOut() {
        profileSteps.verifyProfilePageIsDisplayed()
        profileSteps.clickLogoutButton()
        
    }
}
