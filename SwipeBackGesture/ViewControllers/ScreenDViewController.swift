//
//  ScreenAViewController.swift
//  SwipeBackGesture
//
//  Created by Rivaldo Fernandes on 22/08/25.
//

import UIKit

class ScreenDViewController: BaseViewController {
    
    let mainButton: UIButton = {
        let button = UIButton()
        button.setTitle("Navigate to Screen E", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        return button
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navHeader.title = "Screen D"
        
        view.addSubview(mainButton)
        NSLayoutConstraint.activate([
            mainButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            mainButton.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        mainButton.addTarget(self, action: #selector(navigate), for: .touchUpInside)
        view.backgroundColor = UIColor(red: 0.72, green: 0.87, blue: 1.0, alpha: 1.0)
    }
    
    @objc func navigate() {
        self.navigationController?.pushViewController(ScreenEViewController(), animated: true)
    }
}
