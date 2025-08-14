//
//  ViewController.swift
//  testios
//
//  Created by Vladislav on 05.08.2025.
//

import UIKit

final class SignUpViewController: UIViewController {


    private lazy var signUpView: SignUpView = {
        let view = SignUpView { [weak self] in
            self?.signUp()
        }
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        setup()
    }


}

private extension SignUpViewController {
    
    func setup() {
        self.view.backgroundColor = .systemBackground
        self.view.addSubview(signUpView)
        NSLayoutConstraint.activate([
            signUpView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
            signUpView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            signUpView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }
    
    func signUp() {
        print("button pressed")
        if !((signUpView.firstNameFld.text ?? "").isRussianLetters)  {
            showAlert(title: "Ошибка", message: "Неправильное имя, используйте русские символы")
            return
        }
        if !((signUpView.lastNameFld.text ?? "").isRussianLetters)  {
            showAlert(title: "Ошибка", message: "Неправильная фамилия, используйте русские символы")
            return
        }
        if !((signUpView.passwordFld.text ?? "").isValidPassword)  {
            showAlert(title: "Ошибка", message: "Недопустимый пароль, минимум 8 символов, хотя бы одна буква и цифра")
            return
        }
        if (signUpView.passwordFld.text ?? "") != (signUpView.confirmPasswordFld.text ?? "")  {
            showAlert(title: "Ошибка", message: "Пароли не совпадают")
            return
        }
        UserDefaults.standard.set(signUpView.firstNameFld.text, forKey: "firstName")
        let vc = ProductsViewController()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
        
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        self.present(alert, animated: true)
    }
    
}

extension String {
    var isRussianLetters: Bool {
        let lettersCharacters = CharacterSet(charactersIn: "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯабвгдеёжзийклмнопрстуфхцчшщъыьэюя")
        return CharacterSet(charactersIn: self).isSubset(of: lettersCharacters)
    }
    
    var isValidPassword: Bool {
        let regex = "^(?=.*[A-Za-z])(?=.*\\d).{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: self)
    }
}
