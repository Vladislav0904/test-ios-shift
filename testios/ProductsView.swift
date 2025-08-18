//
//  ProductsView.swift
//  testios
//
//  Created by Vladislav on 09.08.2025.
//

import UIKit


enum Constants {
     static let defaultSpace: CGFloat = 8
}

final class ProductsView: UIView {
    private lazy var helloButton: UIButton = {
        
        var config = UIButton.Configuration.filled()
        config.title = String(localized: "Greetings")
        config.buttonSize = .large
        config.cornerStyle = .medium
        config.baseForegroundColor = .white
        config.baseBackgroundColor = .systemBlue
        
        let btn = UIButton(configuration: config)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(didTapHello), for: .touchUpInside)
        return btn
    }()
    
    private lazy var productStackView: UIStackView = {
        let vw = UIStackView()
        vw.axis = .vertical
        vw.spacing = 8
        vw.translatesAutoresizingMaskIntoConstraints = false
        return vw
    }()
    
    public lazy var productsTableView: UITableView = {
        let vw = UITableView()
        vw.translatesAutoresizingMaskIntoConstraints = false
        vw.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        return vw
    }()
    
    typealias ButtonClickAction = () -> ()
    private var action: ButtonClickAction
    
    init(action: @escaping ButtonClickAction) {
        self.action = action
        super.init(frame: .zero)
        setup()
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @objc func didTapHello(sender: UIButton) {
        action()
    }
}

private extension ProductsView {
    func setup() {
        self.layer.cornerRadius = 10
        self.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(productStackView)
        productStackView.addArrangedSubview(helloButton)
        productStackView.addArrangedSubview(productsTableView)
        
        NSLayoutConstraint.activate([
            productStackView.topAnchor.constraint(equalTo: self.topAnchor, constant: Constants.defaultSpace),
            productStackView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -Constants.defaultSpace),
            productStackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: Constants.defaultSpace),
            productStackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -Constants.defaultSpace),
        ])
    }
}
