//
//  SignUpViewController.swift
//  testios
//
//  Created by Vladislav on 05.08.2025.
//

import UIKit

final class SignUpViewController: UIViewController, SignUpScreen, UITextFieldDelegate {
    weak var coordinator: SignUpCoordinator?
    private let userService: UserService
    private let viewModel = SignUpViewModel()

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
        updateUI()
    }

    private func setupTextFieldDelegates() {
        signUpView.firstNameField.delegate = self
        signUpView.lastNameField.delegate = self
        signUpView.passwordField.delegate = self
        signUpView.confirmPasswordField.delegate = self
    }

    private func updateUI() {
        signUpView.firstNameErrorLabel.text = viewModel.firstNameError ?? ""
        signUpView.firstNameErrorLabel.isHidden = viewModel.firstNameError == nil
        signUpView.lastNameErrorLabel.text = viewModel.lastNameError ?? ""
        signUpView.lastNameErrorLabel.isHidden = viewModel.lastNameError == nil
        signUpView.passwordErrorLabel.text = viewModel.passwordError ?? ""
        signUpView.passwordErrorLabel.isHidden = viewModel.passwordError == nil
        signUpView.confirmPasswordErrorLabel.text = viewModel.confirmPasswordError ?? ""
        signUpView.confirmPasswordErrorLabel.isHidden = viewModel.confirmPasswordError == nil
        signUpView.updateSignUpButtonState(isEnabled: viewModel.validateAll())
    }

    func signUp() {
        guard viewModel.validateAll() else {
            updateUI()
            return
        }
        guard let
                firstName = signUpView.firstNameField.text, !firstName.isEmpty else {
            updateUI()
            return
        }
        let user = User(firstName: firstName)
        userService.setOrUpdateCurrentUser(user)
        coordinator?.didFinishSignUp()
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        guard let stringRange = Range(range, in: currentText) else { return false }
        let updatedText = currentText.replacingCharacters(in: stringRange, with: string)
        switch textField {
        case signUpView.firstNameField:
            viewModel.firstName = updatedText
            _ = viewModel.validateFirstName()
        case signUpView.lastNameField:
            viewModel.lastName = updatedText
            _ = viewModel.validateLastName()
        case signUpView.passwordField:
            viewModel.password = updatedText
            _ = viewModel.validatePassword()
            _ = viewModel.validateConfirmPassword()
        case signUpView.confirmPasswordField:
            viewModel.confirmPassword = updatedText
            _ = viewModel.validateConfirmPassword()
        default:
            break
        }
        updateUI()
        return true
    }
}
