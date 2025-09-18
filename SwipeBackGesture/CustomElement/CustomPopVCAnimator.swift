//
//  CustomPopVCAnimator.swift
//  SwipeBackGesture
//
//  Created by Rivaldo Fernandes on 19/09/25.
//

import UIKit

class CustomPopVCAnimator: NSObject, UIViewControllerAnimatedTransitioning {
    let duration: TimeInterval = 0.3 //Interval swipe transition duration

    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        return duration
    }

    func animateTransition(using context: UIViewControllerContextTransitioning) {
        guard let fromVC = context.viewController(forKey: .from),
              let toVC = context.viewController(forKey: .to) else {
            context.completeTransition(false)
            return
        }

        let container = context.containerView
        container.insertSubview(toVC.view, belowSubview: fromVC.view)

        let width = fromVC.view.frame.width
        toVC.view.frame = fromVC.view.frame.offsetBy(dx: -width / 3, dy: 0)

        UIView.animate(withDuration: duration, animations: {
            fromVC.view.frame = fromVC.view.frame.offsetBy(dx: width, dy: 0)
            toVC.view.frame = toVC.view.frame.offsetBy(dx: width / 3, dy: 0)
        }, completion: { finished in
            context.completeTransition(!context.transitionWasCancelled)
        })
    }
}
