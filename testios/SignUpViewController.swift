//
//  SignUpViewController.swift
//  testios
//
//  Created by Vladislav on 05.08.2025.
//

import UIKit

final class SignUpViewController: UIViewController, SignUpScreen {

    weak var coordinator: SignUpCoordinator?
    private let userService: UserService

    init(userService: UserService) {
            self.userService = userService
            super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private lazy var signUpView: SignUpView = {
        let view = SignUpView { [weak self] in
            self?.signUp()
        }
        return view
    }()

    override func loadView() {
        self.view = signUpView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTextFieldDelegates()
    }

    private func setupTextFieldDelegates() {
        signUpView.firstNameField.delegate = self
        signUpView.lastNameField.delegate = self
        signUpView.passwordField.delegate = self
        signUpView.confirmPasswordField.delegate = self
    }

    private func validateFields() {
        let firstName = signUpView.firstNameField.text ?? ""
        let lastName = signUpView.lastNameField.text ?? ""
        let password = signUpView.passwordField.text ?? ""
        let confirmPassword = signUpView.confirmPasswordField.text ?? ""

        var isValid = true

        if firstName.isEmpty {
            isValid = false
        } else if !Validator.isRussianLetters(firstName) {
            signUpView.firstNameErrorLabel.text = String(localized: "First Name Error")
            signUpView.firstNameErrorLabel.isHidden = false
            isValid = false
        } else {
            signUpView.firstNameErrorLabel.isHidden = true
        }

        if lastName.isEmpty {
            isValid = false
        } else if !Validator.isRussianLetters(lastName) {
            signUpView.lastNameErrorLabel.text = String(localized: "Last Name Error")
            signUpView.lastNameErrorLabel.isHidden = false
            isValid = false
        } else {
            signUpView.lastNameErrorLabel.isHidden = true
        }

        if password.isEmpty {
            isValid = false
        } else if !Validator.isValidPassword(password) {
            signUpView.passwordErrorLabel.text = String(localized: "Password Error")
            signUpView.passwordErrorLabel.isHidden = false
            isValid = false
        } else {
            signUpView.passwordErrorLabel.isHidden = true
        }

        if confirmPassword.isEmpty {
            isValid = false
        } else if password != confirmPassword {
            signUpView.confirmPasswordErrorLabel.text = String(localized: "Confirm Password Error")
            signUpView.confirmPasswordErrorLabel.isHidden = false
            isValid = false
        } else {
            signUpView.confirmPasswordErrorLabel.isHidden = true
        }

        signUpView.updateSignUpButtonState(isEnabled: isValid)
    }

}

private extension SignUpViewController {

    func signUp() {
        let user = User(firstName: signUpView.firstNameField.text!)
        userService.setOrUpdateCurrentUser(user)
        coordinator?.didFinishSignUp()
    }
}

extension SignUpViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
                   replacementString string: String
    ) -> Bool {
        let currentText = textField.text ?? ""
        guard let stringRange = Range(range, in: currentText) else { return false }
        let updatedText = currentText.replacingCharacters(in: stringRange, with: string)
        textField.text = updatedText
        validateFields()
        return false
    }
}
