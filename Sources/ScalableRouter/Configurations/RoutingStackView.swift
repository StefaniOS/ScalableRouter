//  Created by Stepan Vardanyan on 08.11.25.

import SwiftUI

struct RoutingStackView<Route: Hashable, Root: View, Destination: View>: View {
    let router: Router<Route>

    @ViewBuilder
    let rootContent: () -> Root

    @ViewBuilder
    let destination: (Route) -> Destination

    var body: some View {
        RoutingController(router: router, rootContent: rootContent, destination: destination)
            .ignoresSafeArea()
    }
}

private struct RoutingController<Route: Hashable, Content: View, DestinationContent: View>: UIViewControllerRepresentable {

    let router: Router<Route>

    @ViewBuilder
    let rootContent: () -> Content

    @ViewBuilder
    let destination: (Route) -> DestinationContent

    func makeUIViewController(context: Context) -> UINavigationController {
        let rootViewController = makeRootViewController()
        let navigationController = UINavigationController(rootViewController: rootViewController)
        navigationController.navigationBar.prefersLargeTitles = true
        return navigationController
    }

    func updateUIViewController(_ navigationController: UINavigationController, context: Context) {
        guard router.isNavigating else { return }
        guard let route = router.navigationPath.last else { return }
        guard router.presentedItem == nil else { return }
        if router.navigationPath.count > navigationController.viewControllers.count - 1 {
            let destinationViewController = makeDestinationViewController(for: route)
            navigationController.pushViewController(destinationViewController, animated: true)
            router.isNavigating = false
        }
    }

    private func makeRootViewController() -> UIViewController {
        let viewController = UIHostingController(rootView: rootContent())
        if let root = router.root as? Configurable {
            viewController.configure(for: root)
        }
        return viewController
    }

    private func makeDestinationViewController(for route: Route) -> UIViewController {
        let viewController = UIHostingController(rootView: destination(route))
        if let route = route as? Configurable {
            viewController.configure(for: route)
        }
        return viewController
    }
}
