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
        let hostingController = UIHostingController(rootView: rootContent())
        let navigationController = UINavigationController(rootViewController: hostingController)
        setInitialViewControllers(navigationController)
        return navigationController
    }

    func updateUIViewController(_ navigationController: UINavigationController, context: Context) {
        guard router.isNavigating else { return }
        guard let route = router.navigationPath.last else { return }
        guard router.presentedItem == nil else { return }
        if router.navigationPath.count > navigationController.viewControllers.count - 1 {
            let destinationViewController = makeViewController(for: route)
            navigationController.pushViewController(destinationViewController, animated: true)
            router.isNavigating = false
        }
    }

    private func setInitialViewControllers(_ navigationController: UINavigationController) {
        guard !router.navigationPath.isEmpty else { return }
        let viewControllers = router.navigationPath.map {
            makeViewController(for: $0)
        }
        navigationController.setViewControllers(viewControllers, animated: false)
    }

    private func makeViewController(for route: Route) -> UIViewController {
        UIHostingController(rootView: destination(route))
    }
}
