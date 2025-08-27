//
//  Validators.swift
//  testios
//
//  Created by Vladislav on 27.08.2025.
//

import Foundation
class Validator {
    
    static func isRussianLetters(_ text: String) -> Bool {
        let lettersCharacters = CharacterSet(charactersIn: "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯабвгдеёжзийклмнопрстуфхцчшщъыьэюя")
        return CharacterSet(charactersIn: text).isSubset(of: lettersCharacters)
    }
    
    static func isValidPassword(_ password: String) -> Bool {
        let regex = "^(?=.*[A-Za-z])(?=.*\\d).{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: password)
    }
}
