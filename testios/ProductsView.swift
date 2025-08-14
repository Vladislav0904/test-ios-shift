//
//  ProductsView.swift
//  testios
//
//  Created by Vladislav on 09.08.2025.
//

import UIKit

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
        vw.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        vw.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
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
            productStackView.topAnchor.constraint(equalTo: self.topAnchor, constant: 8),
            productStackView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -8),
            productStackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 8),
            productStackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -8),
            ])
    }
}
