//
//  TestData.swift
//  EasyBankUITests
//
//  Created by IT Academy - 6 on 17.03.26.
//

import Foundation

struct TestData {
    static var uniqueEmail: String {
        return "davit_\(Date().timeIntervalSince1970)@test.com"
    }
  
    static let validEmail = "davit@test.com"
    static let validPassword = "StrongPass123!"
    static let invalidEmail = "incorrectEmail"
    static let weakPassword = "123"
    static let badEmail = "The email address is badly formatted."
    static let errorMessage = "The supplied auth credential is malformed or has expired."
}
