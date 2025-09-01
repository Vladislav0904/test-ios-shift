//
//  ProductsView.swift
//  testios
//
//  Created by Vladislav on 09.08.2025.
//

import UIKit

final class ProductsView: UIView {
    enum Constants {
        static let defaultSpace: CGFloat = 8
    }
    private lazy var helloButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = String(localized: "Greetings")
        config.buttonSize = .large
        config.cornerStyle = .medium
        config.baseForegroundColor = .white
        config.baseBackgroundColor = .systemBlue

        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(didTapHello), for: .touchUpInside)
        return button
    }()

    private lazy var productStackView: UIStackView = {
        let view = UIStackView()
        view.axis = .vertical
        view.spacing = 8
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    public lazy var productsTableView: UITableView = {
        let vw = UITableView()
        vw.translatesAutoresizingMaskIntoConstraints = false
        vw.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        return vw
    }()

    typealias ButtonClickAction = () -> Void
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
        backgroundColor = .systemBackground
        layer.cornerRadius = 10
//        translatesAutoresizingMaskIntoConstraints = false
        addSubview(productStackView)
        productStackView.addArrangedSubview(helloButton)
        productStackView.addArrangedSubview(productsTableView)

        NSLayoutConstraint.activate([
            productStackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: Constants.defaultSpace),
            productStackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -Constants.defaultSpace),
            productStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: Constants.defaultSpace),
            productStackView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -Constants.defaultSpace)
        ])
    }
}
