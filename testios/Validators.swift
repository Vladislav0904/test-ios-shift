//
//  Validators.swift
//  testios
//
//  Created by Vladislav on 27.08.2025.
//

import Foundation

protocol ValidationRule {
    var errorMessage: String { get }
    func validate(_ value: String) -> Bool
}

final class FieldValidator {
    private let rules: [ValidationRule]
    init(rules: [ValidationRule]) {
        self.rules = rules
    }
    func validate(_ value: String) -> (isValid: Bool, error: String?) {
        for rule in rules where !rule.validate(value) {
            return (false, rule.errorMessage)
        }
        return (true, nil)
    }
}

struct NotEmptyRule: ValidationRule {
    let errorMessage = String(localized: "Empty Field Error")
    func validate(_ value: String) -> Bool {
        return !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
struct RussianLettersRule: ValidationRule {
    let errorMessage = String(localized: "Name Error")
    func validate(_ value: String) -> Bool {
        let regex = "^[А-Яа-яЁё]+$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: value)
    }
}
struct PasswordRule: ValidationRule {
    let errorMessage = String(localized: "Password Error")
    func validate(_ value: String) -> Bool {
        return value.count >= 8
    }
}
struct ConfirmPasswordRule: ValidationRule {
    let errorMessage = String(localized: "Confirm Password Error")
    let passwordToMatch: String
    func validate(_ value: String) -> Bool {
        return value == passwordToMatch
    }
}
