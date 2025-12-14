import UIKit
import SwiftUI

final class RootViewController: UIViewController {
    
    private var hostingController: UIHostingController<SwiftUIViewHasUIRepresentable?> = .init(rootView: nil)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 10
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        
        let label = UILabel()
        label.text = "4. UIViewController has SwiftUI View inside"
        stack.addArrangedSubview(label)
        
        let rootView = SwiftUIViewHasUIRepresentable(parent: hostingController)
        hostingController.rootView = rootView
        addChild(hostingController)
        view.addSubview(hostingController.view)
        
        let hostingView = hostingController.view!
        stack.addArrangedSubview(hostingView)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])

        hostingController.didMove(toParent: self)
    }
}
