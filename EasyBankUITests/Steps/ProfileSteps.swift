//
//  ProfileSteps.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import XCTest

class ProfileSteps {
    let profilePage = ProfilePage()
    
    func verifyProfilePageIsDisplayed() {
      
        XCTAssertTrue(profilePage.profileTitle.waitForExistence(timeout: 5.0), "not found")
    }
    
    func clickLogoutButton() {
        profilePage.logoutButton.tap()
        profilePage.confirmLogoutButton.tap()
    }
}
