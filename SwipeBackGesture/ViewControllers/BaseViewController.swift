//
//  BaseViewController.swift
//  SwipeBackGesture
//
//  Created by Rivaldo Fernandes on 16/09/25.
//

import UIKit

class BaseViewController: UIViewController, UIGestureRecognizerDelegate {
    let navHeader = NavigationHeader()
    
    ///Varibale for transition animation when swipe back
    var interactiveTransitionController: UIPercentDrivenInteractiveTransition?
    
    ///Variable to listen custom swipe back, you can disable this and set to nil when you don't want use swipe back
    var swipeBackPanGesture: UIScreenEdgePanGestureRecognizer?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavHeader()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupSwipeBackGesture()
        navigationController?.delegate = self
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(true)
        if navigationController?.delegate === self {
            navigationController?.delegate = nil
        }
    }
    
    private func setupNavHeader() {
        navigationController?.setNavigationBarHidden(true, animated: false)
        view.addSubview(navHeader)
        NSLayoutConstraint.activate([
            navHeader.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            navHeader.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            navHeader.topAnchor.constraint(equalTo: view.topAnchor)
        ])
        navHeader.leftButtonAction = { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
    }
    
    ///Method to setup swipe back gesture related to the visibility of BackButton in navigation header and it's action
    func setupSwipeBackGesture() {
        navigationController?.interactivePopGestureRecognizer?.isEnabled = false
            if navHeader.leftButton.isHidden == false && navHeader.leftButtonAction != nil {
                if swipeBackPanGesture == nil {
                    swipeBackPanGesture =  UIScreenEdgePanGestureRecognizer(target: self, action: #selector(swipeBackPanGestureAction(_:)))
                    swipeBackPanGesture?.edges = .left
                    if let gesture = swipeBackPanGesture {
                        view.addGestureRecognizer(gesture)
                    }
                }
                return
            }
        
        if let gesture = swipeBackPanGesture {
            view.removeGestureRecognizer(gesture)
        }
        swipeBackPanGesture = nil
    }
    
    ///Method to handle gesture action and pop current view controller
    @objc func swipeBackPanGestureAction(_ gesture: UIScreenEdgePanGestureRecognizer) {
        let translation = gesture.translation(in: view)
        let progress = min(max(translation.x / view.bounds.width, 0), 1)

        switch gesture.state {
        case .began:
            interactiveTransitionController = UIPercentDrivenInteractiveTransition()
            navHeader.leftButtonAction?()
        
        case .changed:
            interactiveTransitionController?.update(progress)

        case .ended, .cancelled:
            let velocity = gesture.velocity(in: view).x
            let shouldFinish = progress > 0.5 || velocity > 1300

            if shouldFinish {
                interactiveTransitionController?.finish()
            } else {
                interactiveTransitionController?.cancel()
            }
            interactiveTransitionController = nil

        default:
            break
        }
    }
}


extension BaseViewController: UINavigationControllerDelegate {
    ///Navigation controller delegate conformance for interaction transition swipe back
    func navigationController(
        _ navigationController: UINavigationController,
        interactionControllerFor animationController: UIViewControllerAnimatedTransitioning)
        -> UIViewControllerInteractiveTransitioning? {
        return interactiveTransitionController
    }

    ///Navigation controller delegate conformance for animation transition swipe back
    func navigationController(
        _ navigationController: UINavigationController,
        animationControllerFor operation: UINavigationController.Operation,
        from fromVC: UIViewController,
        to toVC: UIViewController)
    -> UIViewControllerAnimatedTransitioning? {
        if operation == .pop {
            if navHeader.leftButtonAction != nil {
                return CustomPopVCAnimator()
            }
        }
        return nil
    }
}
