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
        
        let btn = UIButton(configuration: config)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.isEnabled = false
        btn.addTarget(self, action: #selector(didTapSignIn), for: .touchUpInside)
        return btn
    }()
    
    private lazy var titleLbl: UILabel = {
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.text = String(localized: "Registration")
        lbl.font = .systemFont(ofSize: 24, weight: .bold)
        return lbl
    }()
    
    
    private lazy var firstNameLbl: UILabel = {
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.text = String(localized: "First Name")
        lbl.font = .systemFont(ofSize: 15, weight: .bold)
        return lbl
    }()
    
    
    public lazy var firstNameFld: UITextField = {
        let fld = UITextField()
        fld.translatesAutoresizingMaskIntoConstraints = false
        fld.borderStyle = .roundedRect
        fld.placeholder = String(localized: "Enter First Name")
        fld.textContentType = .name
        fld.delegate = self
        return fld
    }()
    
    private lazy var lastNameLbl: UILabel = {
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.text = String(localized: "Last Name")
        lbl.font = .systemFont(ofSize: 15, weight: .bold)
        return lbl
    }()
    
    public lazy var lastNameFld: UITextField = {
        let fld = UITextField()
        fld.translatesAutoresizingMaskIntoConstraints = false
        fld.borderStyle = .roundedRect
        fld.placeholder = String(localized: "Enter Last Name")
        fld.textContentType = .givenName
        fld.delegate = self
        return fld
    }()
    
    private lazy var birthDateLbl: UILabel = {
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.text = String(localized: "Birth Date")
        lbl.font = .systemFont(ofSize: 15, weight: .bold)
        return lbl
    }()
    
    public lazy var birthDateFld: UIDatePicker = {
        let fld = UIDatePicker()
        fld.translatesAutoresizingMaskIntoConstraints = false
        fld.datePickerMode = .date
        fld.contentHorizontalAlignment = .left
        let calendar = Calendar.current
        let now = Date()
        let minDate = calendar.date(byAdding: .year, value: -100, to: now)
        let maxDate = calendar.date(byAdding: .year, value: -18, to: now)
        fld.minimumDate = minDate
        fld.maximumDate = maxDate
        return fld
    }()
    
    private lazy var passwordLbl: UILabel = {
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.text = String(localized: "Password")
        lbl.font = .systemFont(ofSize: 15, weight: .bold)
        return lbl
    }()
    
    public lazy var passwordFld: UITextField = {
        let fld = UITextField()
        fld.translatesAutoresizingMaskIntoConstraints = false
        fld.borderStyle = .roundedRect
        fld.placeholder = String(localized: "Enter Password")
        fld.delegate = self
        fld.autocorrectionType = .no
        return fld
    }()
    
    private lazy var confirmPasswordLbl: UILabel = {
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.text = String(localized: "Confirm Password")
        lbl.font = .systemFont(ofSize: 15, weight: .bold)
        return lbl
    }()
    
    public lazy var confirmPasswordFld: UITextField = {
        let fld = UITextField()
        fld.translatesAutoresizingMaskIntoConstraints = false
        fld.borderStyle = .roundedRect
        fld.placeholder = String(localized: "Confirm Password")
        fld.autocorrectionType = .no
        return fld
    }()
    
    private lazy var signUpStackView: UIStackView = {
        let vw = UIStackView()
        vw.axis = .vertical
        vw.spacing = 8
        vw.translatesAutoresizingMaskIntoConstraints = false
        return vw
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
        signUpStackView.addArrangedSubview(titleLbl)
        signUpStackView.addArrangedSubview(firstNameLbl)
        signUpStackView.addArrangedSubview(firstNameFld)
        signUpStackView.addArrangedSubview(lastNameLbl)
        signUpStackView.addArrangedSubview(lastNameFld)
        signUpStackView.addArrangedSubview(birthDateLbl)
        signUpStackView.addArrangedSubview(birthDateFld)
        signUpStackView.addArrangedSubview(passwordLbl)
        signUpStackView.addArrangedSubview(passwordFld)
        signUpStackView.addArrangedSubview(confirmPasswordLbl)
        signUpStackView.addArrangedSubview(confirmPasswordFld)
        signUpStackView.addArrangedSubview(signUpButton)
        
        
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
            !(firstNameFld.text ?? "").isEmpty &&
            !(lastNameFld.text ?? "").isEmpty &&
            !(confirmPasswordFld.text ?? "").isEmpty &&
            !(passwordFld.text ?? "").isEmpty

        var fieldsFilledNow = allFieldsFilled
        switch textField {
        case firstNameFld:
            fieldsFilledNow = !updatedText.isEmpty &&
                              !(lastNameFld.text ?? "").isEmpty &&
                              !(confirmPasswordFld.text ?? "").isEmpty &&
                              !(passwordFld.text ?? "").isEmpty
        case lastNameFld:
            fieldsFilledNow = !(firstNameFld.text ?? "").isEmpty &&
                              !updatedText.isEmpty &&
                              !(confirmPasswordFld.text ?? "").isEmpty &&
                              !(passwordFld.text ?? "").isEmpty
        case confirmPasswordFld:
            fieldsFilledNow = !(firstNameFld.text ?? "").isEmpty &&
                              !(lastNameFld.text ?? "").isEmpty &&
                              !updatedText.isEmpty &&
                              !(passwordFld.text ?? "").isEmpty
        case passwordFld:
            fieldsFilledNow = !(firstNameFld.text ?? "").isEmpty &&
                              !(lastNameFld.text ?? "").isEmpty &&
                              !(confirmPasswordFld.text ?? "").isEmpty &&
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
