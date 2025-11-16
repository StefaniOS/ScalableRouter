//  Created by Stepan Vardanyan on 27.11.24.

import SwiftUI
import os.log

public struct RoutingView<Route, Content>: View where Route: (Hashable & Identifiable), Content: View {

    @Bindable
    private var router: Router<Route>

    private let presentedRoot: Route

    private let hasNavigation: Bool

    private let rootContent: Content

    private let content: (Route, Router<Route>) -> Content

    @State private var navigationController: UINavigationController?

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
            .show(item: $router.presentedItem,
                  style: router.presentationStyle,
                  content: makePresentedContent)
    }

    @ViewBuilder
    var contentView: some View {
        if hasNavigation {
            navigationStack
        } else {
            content(presentedRoot, router)
        }
    }

    private var navigationStack: some View {
        NavigationStack {
            UIHostingController(rootView: rootContent)
                .rootView
                .viewController {
                    navigationController = $0.navigationController
                }
        }
        .onChange(of: router.navigationPath, onNavigationPathChange)
    }
}

// MARK: - Navigation Methods

extension RoutingView {
    private func makeDestinationViewController(for route: Route) -> UIViewController {
        let rootView = content(route, router).configure(for: route)
        let viewController = UIHostingController(rootView: rootView)
        viewController.configure(for: route)
        return viewController
    }

    private func onNavigationPathChange(_ oldValue: [Route], _ newValue: [Route]) {
        if newValue.count > oldValue.count {
            guard let route = newValue.last else { return }
            let destinationViewController = makeDestinationViewController(for: route)
            navigationController?.pushViewController(destinationViewController, animated: true)
        } else if newValue.count == oldValue.count - 1 {
            navigationController?.popViewController(animated: true)
        } else if newValue.count == 0 {
            navigationController?.popToRootViewController(animated: true)
        } else {
            let index = newValue.count - 1
            guard let count = navigationController?.viewControllers.count, count > index else { return }
            guard let viewController = navigationController?.viewControllers[index] else {
                Logger.log(level: .warning, "Could not find view controller to pop to")
                return
            }
            navigationController?.popToViewController(viewController, animated: true)
        }
    }
}

// MARK: - Presentation Methods

extension RoutingView {
    private func makePresentedContent(for item: Route) -> some View {
        guard let root = router.root else {
            assertionFailure("Root route must not be nil")
            return self
        }
        let newRouter = Router(root: root, presentingRouter: router)
        return RoutingView(presentedRoot: item, router: newRouter, navigable: router.hasNavigation, content: content)
    }
}

extension View {

    @ViewBuilder
    fileprivate func show<Item, Content>(
        item: Binding<Item?>,
        style: PresentationStyle,
        @ViewBuilder content: @escaping (Item) -> Content
    ) -> some View where Item: Identifiable, Content: View {
        switch style {
        case .fullscreen:
            #if !os(macOS)
            fullScreenCover(item: item, content: content)
            #endif
        case .sheet:
            sheet(item: item, content: content)
        }
    }
}
