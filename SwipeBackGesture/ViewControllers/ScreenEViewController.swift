//
//  ScreenAViewController.swift
//  SwipeBackGesture
//
//  Created by Rivaldo Fernandes on 22/08/25.
//

import UIKit

class ScreenEViewController: BaseViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navHeader.title = "Screen E"
        view.backgroundColor = UIColor(red: 0.89, green: 0.80, blue: 0.95, alpha: 1.0)
        
        navHeader.leftButtonAction = { [weak self] in
            if let destinationVC = self?.navigationController?.viewControllers.first(where: { $0.isKind(of: ScreenBViewController.self)}) {
                self?.navigationController?.popToViewController(destinationVC, animated: true)
            }
        }
    }
}
