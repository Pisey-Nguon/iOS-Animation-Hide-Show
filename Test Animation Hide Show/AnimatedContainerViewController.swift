//
//  AnimatedContainerViewController.swift
//  Test Animation Hide Show
//
//  Created by Assistant on 26/12/25.
//

import UIKit

/// A simple container that demonstrates adding/removing a content view with basic show/hide animations.
final class AnimatedContainerViewController: UIViewController {

    private let contentView = UIView()
    private let toggleButton = UIButton(type: .system)
    private var isContentVisible = true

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

        // Configure button
        toggleButton.translatesAutoresizingMaskIntoConstraints = false
        toggleButton.setTitle("Hide", for: .normal)
        toggleButton.addTarget(self, action: #selector(toggleContent), for: .touchUpInside)

        view.addSubview(contentView)
        view.addSubview(toggleButton)

        NSLayoutConstraint.activate([
            // Content view fills most of the area
            contentView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            contentView.bottomAnchor.constraint(equalTo: toggleButton.topAnchor, constant: -16),

            // Button at bottom
            toggleButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            toggleButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        ])
    }

    @objc private func toggleContent() {
        isContentVisible.toggle()
        let title = isContentVisible ? "Hide" : "Show"
        toggleButton.setTitle(title, for: .normal)

        // Animate a simple fade + scale for show/hide
        if isContentVisible {
            contentView.isHidden = false
            contentView.alpha = 0
            contentView.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            UIView.animate(withDuration: 0.25, delay: 0, options: [.curveEaseInOut]) {
                self.contentView.alpha = 1
                self.contentView.transform = .identity
            }
        } else {
            UIView.animate(withDuration: 0.2, delay: 0, options: [.curveEaseInOut]) {
                self.contentView.alpha = 0
                self.contentView.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            } completion: { _ in
                self.contentView.isHidden = true
                self.contentView.transform = .identity
            }
        }
    }
}

