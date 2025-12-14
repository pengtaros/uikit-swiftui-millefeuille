//
//  SomeUIViewHasSwiftUIView 2.swift
//  uikit-swiftui-millefeuille
//
//  Created by Sakaguchi Yutaro on 2025/12/14.
//

import UIKit
import SwiftUI

final class SomeUIViewHasSwiftUIView: UIView {
    
    private lazy var hostingController = UIHostingController(rootView: SomeSwiftUIView())
    
    init(parent: UIViewController?) {
        super.init(frame: .zero)
        guard let parent = parent else { return }
        
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 10
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.backgroundColor = .green
        addSubview(stack)
        
        let label = UILabel()
        label.text = "2. UIView has SwiftUI View inside"
        stack.addArrangedSubview(label)
        
        parent.addChild(hostingController)
        stack.addArrangedSubview(hostingController.view)
        hostingController.view.backgroundColor = .clear
        
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        
        hostingController.didMove(toParent: parent)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
