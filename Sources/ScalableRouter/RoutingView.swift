//  Created by Stepan Vardanyan on 27.11.24.

import SwiftUI

public struct RoutingView<Route, Content>: View where Route: Hashable, Content: View {

    @Bindable
    private var router: Router<Route>

    private let presentedRoot: Route

    private let hasNavigation: Bool

    private let rootContent: Content

    private let content: (Route, Router<Route>) -> Content

    /// Internal initializer used to present a new route with its own navigation context.
    fileprivate init(presentedRoot: Route,
                     router: Router<Route>,
                     navigable: Bool,
                     @ViewBuilder content: @escaping (_ route: Route, _ router: Router<Route>) -> Content) {
        _router = Bindable(router)
        self.presentedRoot = presentedRoot
        self.hasNavigation = navigable
        self.rootContent = content(presentedRoot, router)
        self.content = content
    }

    /// Initializes the view with a router and a content builder closure.
    ///
    /// - Parameters:
    ///   - router: The `Router` instance used to manage navigation or routing logic.
    ///   - content: A closure that builds the view content.
    ///              It takes two parameters:
    ///                1. `route`: The current route of type `Route`.
    ///                2. `router`: The current router instance to allow for additional routing logic.
    ///                           Use this for parameter to navigate inside the top presented view in case it allows navigation.
    public init(router: Router<Route>,
                @ViewBuilder content: @escaping (_ route: Route, _ router: Router<Route>) -> Content) {
        _router = Bindable(router)
        guard let root = router.root else { fatalError("Root route must not be nil") }
        self.presentedRoot = root
        self.hasNavigation = true
        self.rootContent = content(root, router)
        self.content = content
    }

    public var body: some View {
        contentView
            .showFullScreen(item: $router.presentedFullscreenItem, content: makePresentedContent)
            .showSheet(item: $router.presentedSheetItem, content: makePresentedContent)
    }

    @ViewBuilder
    var contentView: some View {
        if hasNavigation {
            navigationStack
        } else {
            rootContent
        }
    }

    private var navigationStack: some View {
        NavigationStack {
            makeRootView()
        }
        .onChange(of: router.navigationPath, onNavigationPathChange)
    }
}

// MARK: - Navigation Methods

extension RoutingView {
    private func makeRootView() -> some View {
        let rootView = rootContent
            .configure(for: router.root)
            .viewController {
                router.navigationController = $0.navigationController
            }
        let rootViewController = UIHostingController(rootView: rootView)
        rootViewController.configure(for: router.root)
        return rootViewController.rootView
    }

    private func makeDestinationViewController(for route: Route) -> UIViewController {
        let rootView = content(route, router).configure(for: route)
        let viewController = UIHostingController(rootView: rootView)
        viewController.configure(for: route)
        return viewController
    }

    private func onNavigationPathChange(_ oldValue: [Route], _ newValue: [Route]) {
        guard let navigationController = router.navigationController else { return }
        if newValue.count > oldValue.count {
            guard let route = newValue.last else { return }
            let destinationViewController = makeDestinationViewController(for: route)
            navigationController.pushViewController(destinationViewController, animated: true)
        } else if newValue.count == oldValue.count - 1 {
            navigationController.popViewController(animated: true)
        } else if newValue.count == 0 {
            navigationController.popToRootViewController(animated: true)
        } else {
            let index = newValue.count - 1
            guard navigationController.viewControllers.count > index else { return }
            let viewController = navigationController.viewControllers[index]
            navigationController.popToViewController(viewController, animated: true)
        }
    }
}

// MARK: - Presentation Methods

extension RoutingView {
    /// Creates the content view for a presented route.
    ///
    /// This function is responsible for creating a new `RoutingView` instance when a route needs to be presented
    /// (e.g., as a sheet, popover, or fullscreen cover). It establishes the proper router hierarchy by creating
    /// a new router that has the current router as its parent.
    ///
    /// - Parameter item: The route to be presented
    /// - Returns: A new `RoutingView` configured for the presented route with its own router context
    ///
    /// - Note: The returned view inherits navigation capabilities from the presenting router,
    ///         allowing nested navigation within presented content when appropriate.
    private func makePresentedContent(for item: Route) -> some View {
        let presentingRouter = router
        let presentedRouter = Router(root: item, presentingRouter: presentingRouter)
        let navigable = presentingRouter.hasNavigation
        return RoutingView(presentedRoot: item, router: presentedRouter, navigable: navigable, content: content)
    }
}
