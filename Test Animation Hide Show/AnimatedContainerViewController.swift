//
//  AnimatedContainerViewController.swift
//  Test Animation Hide Show
//
//  Created by Assistant on 26/12/25.
//

import UIKit

extension UIView {
    func animateShow(heightConstraint: NSLayoutConstraint, to expandedHeight: CGFloat, duration: TimeInterval = 0.3) {
        // Prepare to expand
        isHidden = false
        alpha = 0
        transform = CGAffineTransform(scaleX: 0.95, y: 0.95)

        // Start from collapsed height
        let original = heightConstraint.constant
        heightConstraint.constant = 0
        superview?.layoutIfNeeded()

        // Animate to expanded height
        heightConstraint.constant = expandedHeight
        UIView.animate(withDuration: duration, delay: 0, options: [.curveEaseInOut]) {
            self.superview?.layoutIfNeeded()
            self.alpha = 1
            self.transform = .identity
        } completion: { _ in
            // Restore stored height if needed (keep expandedHeight as the new value)
            heightConstraint.constant = expandedHeight
        }
    }

    func animateHide(heightConstraint: NSLayoutConstraint, duration: TimeInterval = 0.3, completion: (() -> Void)? = nil) {
        // Fade/scale out, then collapse height so siblings slide
        UIView.animate(withDuration: 0.2, delay: 0, options: [.curveEaseInOut]) {
            self.alpha = 0
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        } completion: { _ in
            heightConstraint.constant = 0
            UIView.animate(withDuration: duration, delay: 0, options: [.curveEaseInOut]) {
                self.superview?.layoutIfNeeded()
            } completion: { _ in
                self.isHidden = true
                self.transform = .identity
                completion?()
            }
        }
    }
}

/// A simple container that demonstrates adding/removing a content view with basic show/hide animations.
final class AnimatedContainerViewController: UIViewController {

    private let contentView = UIView()
    private let toggleButton = UIButton(type: .system)
    private var isContentVisible = true
    private let belowView = UIView()
    private var contentHeightConstraint: NSLayoutConstraint!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .secondarySystemBackground
        setupUI()
    }

    private func setupUI() {
        // Configure content view
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.backgroundColor = .systemBlue
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true

        // Configure view directly below the blue content
        belowView.translatesAutoresizingMaskIntoConstraints = false
        belowView.backgroundColor = .tertiarySystemFill
        belowView.layer.cornerRadius = 10
        belowView.layer.masksToBounds = true

        // Configure button
        toggleButton.translatesAutoresizingMaskIntoConstraints = false
        toggleButton.setTitle("Hide", for: .normal)
        toggleButton.addTarget(self, action: #selector(toggleContent), for: .touchUpInside)

        view.addSubview(contentView)
        view.addSubview(belowView)
        view.addSubview(toggleButton)

        NSLayoutConstraint.activate([
            // Content view at the top
            contentView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            // Below view sits directly under content view
            belowView.topAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 12),
            belowView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            belowView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            belowView.heightAnchor.constraint(equalToConstant: 80),

            // Button under the belowView
            toggleButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            toggleButton.topAnchor.constraint(equalTo: belowView.bottomAnchor, constant: 16),
            toggleButton.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        ])

        // Store adjustable height constraint for contentView
        contentHeightConstraint = contentView.heightAnchor.constraint(equalToConstant: 220)
        contentHeightConstraint.isActive = true
    }

    @objc private func toggleContent() {
        isContentVisible.toggle()
        let title = isContentVisible ? "Hide" : "Show"
        toggleButton.setTitle(title, for: .normal)

        let duration: TimeInterval = 0.3
        let expanded: CGFloat = 220

        if isContentVisible {
            contentView.animateShow(heightConstraint: contentHeightConstraint, to: expanded, duration: duration)
        } else {
            contentView.animateHide(heightConstraint: contentHeightConstraint, duration: duration)
        }
    }
}

