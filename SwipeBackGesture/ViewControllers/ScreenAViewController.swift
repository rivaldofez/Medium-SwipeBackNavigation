//
//  ScreenAViewController.swift
//  SwipeBackGesture
//
//  Created by Rivaldo Fernandes on 22/08/25.
//

import UIKit

class ScreenAViewController: BaseViewController {
    
    let mainButton: UIButton = {
        let button = UIButton()
        button.setTitle("Navigate to Screen B", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        return button
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navHeader.title = "Screen A"
        navHeader.leftButton.isHidden = true
        
        view.addSubview(mainButton)
        NSLayoutConstraint.activate([
            mainButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            mainButton.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        mainButton.addTarget(self, action: #selector(navigate), for: .touchUpInside)
        view.backgroundColor = UIColor(red: 1.0, green: 0.77, blue: 0.80, alpha: 1.0)
    }
    
    @objc func navigate() {
        self.navigationController?.pushViewController(ScreenBViewController(), animated: true)
    }
}
