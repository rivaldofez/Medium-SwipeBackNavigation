//
//  CustomNavigationBar.swift
//  SwipeBackGesture
//
//  Created by Rivaldo Fernandes on 16/09/25.
//

import UIKit


final class NavigationHeader: UIView {
    
    var leftButtonAction: (() -> Void)?
    
    var title: String? {
        didSet { titleLabel.text = title }
    }
    
    let leftButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "arrow.left"), for: .normal)
        button.tintColor = .label
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        label.textAlignment = .center
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let backgroundView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBackground
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private var heightConstraint: NSLayoutConstraint!
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(backgroundView)
        addSubview(leftButton)
        addSubview(titleLabel)
        
        leftButton.addTarget(self, action: #selector(leftTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            backgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            backgroundView.topAnchor.constraint(equalTo: topAnchor),
            backgroundView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            leftButton.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor, constant: 8),
            leftButton.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8),
            leftButton.widthAnchor.constraint(equalToConstant: 36),
            leftButton.heightAnchor.constraint(equalToConstant: 36),
            
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: leftButton.centerYAnchor)
        ])
        
        heightConstraint = heightAnchor.constraint(equalToConstant: 44 + safeAreaInsets.top)
        heightConstraint.isActive = true
    }
    
    override func safeAreaInsetsDidChange() {
        super.safeAreaInsetsDidChange()
        heightConstraint.constant = 44 + safeAreaInsets.top
    }
    
    @objc private func leftTapped() {
        leftButtonAction?()
    }
}
