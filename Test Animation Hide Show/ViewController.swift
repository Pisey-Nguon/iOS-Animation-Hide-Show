//
//  ViewController.swift
//  Test Animation Hide Show
//
//  Created by Pisey Nguon on 26/12/25.
//

import UIKit

class ViewController: UIViewController {

    private let demoController = AnimatedContainerViewController()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        embedDemo()
    }

    private func embedDemo() {
        addChild(demoController)
        demoController.view.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(demoController.view)

        NSLayoutConstraint.activate([
            demoController.view.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            demoController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            demoController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            demoController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        demoController.didMove(toParent: self)
    }
}

