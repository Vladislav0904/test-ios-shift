//
//  SignUpView.swift
//  testios
//
//  Created by Vladislav on 06.08.2025.
//

import UIKit

final class SignUpView: UIView {

    enum Constants {
        static let defaultSpace: CGFloat = 8
    }
    
    private lazy var signUpButton: UIButton = {

        var config = UIButton.Configuration.filled()
        config.title = String(localized: "Sign Up")
        config.buttonSize = .large
        config.cornerStyle = .medium
        config.baseForegroundColor = .white
        config.baseBackgroundColor = .systemGreen

        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.isEnabled = false
        button.addTarget(self, action: #selector(didTapSignIn), for: .touchUpInside)
        return button
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = String(localized: "Registration")
        label.font = .systemFont(ofSize: 24, weight: .bold)
        return label
    }()

    private lazy var firstNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = String(localized: "First Name")
        label.font = .systemFont(ofSize: 15, weight: .bold)
        return label
    }()

    public lazy var firstNameField: UITextField = {
        let field = UITextField()
        field.translatesAutoresizingMaskIntoConstraints = false
        field.borderStyle = .roundedRect
        field.placeholder = String(localized: "Enter First Name")
        field.textContentType = .name
        field.delegate = self
        return field
    }()

    public lazy var firstNameErrorLabel: UILabel = {
        let label = UILabel()
        label.textColor = .red
        label.font = UIFont.systemFont(ofSize: 12)
        label.isHidden = true
        return label
    }()

    private lazy var lastNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = String(localized: "Last Name")
        label.font = .systemFont(ofSize: 15, weight: .bold)
        return label
    }()

    public lazy var lastNameField: UITextField = {
        let field = UITextField()
        field.translatesAutoresizingMaskIntoConstraints = false
        field.borderStyle = .roundedRect
        field.placeholder = String(localized: "Enter Last Name")
        field.textContentType = .givenName
        field.delegate = self
        return field
    }()

    public lazy var lastNameErrorLabel: UILabel = {
        let label = UILabel()
        label.textColor = .red
        label.font = UIFont.systemFont(ofSize: 12)
        label.isHidden = true
        return label
    }()

    private lazy var birthDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = String(localized: "Birth Date")
        label.font = .systemFont(ofSize: 15, weight: .bold)
        return label
    }()

    public lazy var birthDateField: UIDatePicker = {
        let field = UIDatePicker()
        field.translatesAutoresizingMaskIntoConstraints = false
        field.datePickerMode = .date
        field.contentHorizontalAlignment = .left
        let calendar = Calendar.current
        let now = Date()
        let minDate = calendar.date(byAdding: .year, value: -100, to: now)
        let maxDate = calendar.date(byAdding: .year, value: -18, to: now)
        field.minimumDate = minDate
        field.maximumDate = maxDate
        return field
    }()

    private lazy var passwordLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = String(localized: "Password")
        label.font = .systemFont(ofSize: 15, weight: .bold)
        return label
    }()

    public lazy var passwordField: UITextField = {
        let field = UITextField()
        field.translatesAutoresizingMaskIntoConstraints = false
        field.borderStyle = .roundedRect
        field.placeholder = String(localized: "Enter Password")
        field.delegate = self
        field.autocorrectionType = .no
        return field
    }()

    public lazy var passwordErrorLabel: UILabel = {
        let label = UILabel()
        label.textColor = .red
        label.font = UIFont.systemFont(ofSize: 12)
        label.isHidden = true
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.5
        label.numberOfLines = 0
        return label
    }()

    private lazy var confirmPasswordLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = String(localized: "Confirm Password")
        label.font = .systemFont(ofSize: 15, weight: .bold)
        return label
    }()

    public lazy var confirmPasswordField: UITextField = {
        let field = UITextField()
        field.translatesAutoresizingMaskIntoConstraints = false
        field.borderStyle = .roundedRect
        field.placeholder = String(localized: "Confirm Password")
        field.autocorrectionType = .no
        return field
    }()

    public lazy var confirmPasswordErrorLabel: UILabel = {
        let label = UILabel()
        label.textColor = .red
        label.font = UIFont.systemFont(ofSize: 12)
        label.isHidden = true
        return label
    }()

    private lazy var signUpStackView: UIStackView = {
        let view = UIStackView()
        view.axis = .vertical
        view.spacing = 8
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private var action: () -> Void
    
    init(action: @escaping () -> Void) {
        self.action = action
        super.init(frame: .zero)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension SignUpView {
    func setup() {
        backgroundColor = .systemBackground
        layer.cornerRadius = 10
        self.addSubview(signUpStackView)
        [titleLabel, firstNameLabel, firstNameField,
         firstNameErrorLabel,lastNameLabel, lastNameField,
         lastNameErrorLabel, birthDateLabel, birthDateField,
         passwordLabel, passwordField, passwordErrorLabel,
         confirmPasswordLabel, confirmPasswordField,
         confirmPasswordErrorLabel, signUpButton]
            .forEach(signUpStackView.addArrangedSubview)
        NSLayoutConstraint.activate([
            signUpStackView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            signUpStackView.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            signUpStackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: Constants.defaultSpace),
            signUpStackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -Constants.defaultSpace)
        ])
    }
}

extension SignUpView: UITextFieldDelegate {

    @objc func didTapSignIn(sender: UIButton) {
        action()
    }

    func updateSignUpButtonState(isEnabled: Bool) {
        signUpButton.isEnabled = isEnabled
    }
}
