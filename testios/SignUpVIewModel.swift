//
//  SignUpVIewModel.swift
//  testios
//
//  Created by Vladislav on 01.09.2025.
//

final class SignUpViewModel {

    var firstName: String = ""
    var lastName: String = ""
    var password: String = ""
    var confirmPassword: String = ""

    private lazy var firstNameValidator = FieldValidator(rules: [NotEmptyRule(), RussianLettersRule()])
    private lazy var lastNameValidator = FieldValidator(rules: [NotEmptyRule(), RussianLettersRule()])
    private lazy var passwordValidator = FieldValidator(rules: [NotEmptyRule(), PasswordRule()])
    private var confirmPasswordValidator: FieldValidator {
        FieldValidator(rules: [NotEmptyRule(), ConfirmPasswordRule(passwordToMatch: password)])
    }

    var firstNameError: String?
    var lastNameError: String?
    var passwordError: String?
    var confirmPasswordError: String?

    func validateFirstName() -> Bool {
        let result = firstNameValidator.validate(firstName)
        firstNameError = result.error
        return result.isValid
    }

    func validateLastName() -> Bool {
        let result = lastNameValidator.validate(lastName)
        lastNameError = result.error
        return result.isValid
    }

    func validatePassword() -> Bool {
        let result = passwordValidator.validate(password)
        passwordError = result.error
        return result.isValid
    }

    func validateConfirmPassword() -> Bool {
        let result = confirmPasswordValidator.validate(confirmPassword)
        confirmPasswordError = result.error
        return result.isValid
    }

    func validateAll() -> Bool {
        let firstNameValid = validateFirstName()
        let lastNameValid = validateLastName()
        let passwordValid = validatePassword()
        let confirmPasswordValid = validateConfirmPassword()
        return firstNameValid && lastNameValid && passwordValid && confirmPasswordValid
    }
}
