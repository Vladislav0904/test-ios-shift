//
//  SignUpView.swift
//  testios
//
//  Created by Vladislav on 06.08.2025.
//

import UIKit

final class SignUpView: UIView {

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
    
    private lazy var signUpStackView: UIStackView = {
        let view = UIStackView()
        view.axis = .vertical
        view.spacing = 8
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private var action: () -> ()
    
    init(action: @escaping () -> ()) {
        self.action = action
        super.init(frame: .zero)
        setup()
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    /*
    // Only override draw() if you perform custom drawing.
    // An empty implementation adversely affects performance during animation.
    override func draw(_ rect: CGRect) {
        // Drawing code
    }
    */

}


private extension SignUpView {
    func setup() {
        self.layer.cornerRadius = 10
        self.backgroundColor = UIColor.lightGray.withAlphaComponent(0.2)
        self.translatesAutoresizingMaskIntoConstraints = false

        self.addSubview(signUpStackView)
        signUpStackView.addArrangedSubview(titleLabel)
        signUpStackView.addArrangedSubview(signUpButton)
        [titleLabel,  firstNameLabel, lastNameLabel, lastNameField, birthDateLabel, birthDateField, passwordLabel, passwordField, confirmPasswordLabel, confirmPasswordField].forEach(signUpStackView.addArrangedSubview)
        
        NSLayoutConstraint.activate([
            signUpStackView.topAnchor.constraint(equalTo: self.topAnchor, constant: 8),
            signUpStackView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -8),
            signUpStackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 8),
            signUpStackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -8),
        ])
    }
    
    
}

extension SignUpView: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        guard let textRange = Range(range, in: currentText) else { return true }
        let updatedText = currentText.replacingCharacters(in: textRange, with: string)
        
        let allFieldsFilled =
            !(firstNameField.text ?? "").isEmpty &&
            !(lastNameField.text ?? "").isEmpty &&
            !(confirmPasswordField.text ?? "").isEmpty &&
            !(passwordField.text ?? "").isEmpty

        var fieldsFilledNow = allFieldsFilled
        switch textField {
        case firstNameField:
            fieldsFilledNow = !updatedText.isEmpty &&
                              !(lastNameField.text ?? "").isEmpty &&
                              !(confirmPasswordField.text ?? "").isEmpty &&
                              !(passwordField.text ?? "").isEmpty
        case lastNameField:
            fieldsFilledNow = !(firstNameField.text ?? "").isEmpty &&
                              !updatedText.isEmpty &&
                              !(confirmPasswordField.text ?? "").isEmpty &&
                              !(passwordField.text ?? "").isEmpty
        case confirmPasswordField:
            fieldsFilledNow = !(firstNameField.text ?? "").isEmpty &&
                              !(lastNameField.text ?? "").isEmpty &&
                              !updatedText.isEmpty &&
                              !(passwordField.text ?? "").isEmpty
        case passwordField:
            fieldsFilledNow = !(firstNameField.text ?? "").isEmpty &&
                              !(lastNameField.text ?? "").isEmpty &&
                              !(confirmPasswordField.text ?? "").isEmpty &&
                              !updatedText.isEmpty
        default:
            break
        }
        signUpButton.isEnabled = fieldsFilledNow
        return true;
    }
    
    @objc func didTapSignIn(sender: UIButton) {
        action()
    }
}
