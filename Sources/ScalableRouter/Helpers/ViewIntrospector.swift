//  Created by Stepan Vardanyan on 15.11.25.

import SwiftUI

extension View {
    func viewController(completion: @escaping (_ viewController: UIViewController) -> Void) -> some View {
        self.background {
            ViewControllerRepresentable(completion: completion)
        }
    }
}

// MARK: - ViewControllerRepresentable

private struct ViewControllerRepresentable: UIViewControllerRepresentable {
    // MARK: Nested Types

    class Coordinator: UIViewController {
        // MARK: Properties

        fileprivate var completion: ((UIViewController) -> Void)?

        // MARK: Lifecycle

        init(completion: ((UIViewController) -> Void)?) {
            self.completion = completion
            super.init(nibName: nil, bundle: nil)
        }

        @available(*, unavailable)
        required init?(coder _: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }

        // MARK: Overridden Functions

        override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
            completion?(self)
        }

        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
        }
    }

    // MARK: Properties

    var completion: ((UIViewController) -> Void)?

    // MARK: Static Functions

    static func dismantleUIViewController(_: UIViewControllerType, coordinator: Coordinator) {
        coordinator.completion = nil
    }

    // MARK: Functions

    func makeCoordinator() -> Coordinator {
        Coordinator(completion: completion)
    }

    func makeUIViewController(context: Context) -> some UIViewController {
        context.coordinator
    }

    func updateUIViewController(_: UIViewControllerType, context _: Context) {}
}
