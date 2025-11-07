//  Created by Stepan Vardanyan on 27.11.24.

import SwiftUI

public struct RoutingView<Route, Content>: View where Route: Identifiable, Route: Hashable, Content: View {

    @Bindable
    private var router: Router<Route>

    private let presentedRoot: Route

    private let hasNavigation: Bool

    private let rootContent: Content

    @ViewBuilder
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
        if hasNavigation {
            NavigationStack(path: $router.navigationPath) {
                rootView
                    .show(item: $router.presentedItem,
                          style: router.presentationStyle,
                          content: makePresentedContent)
            }
        } else {
            content(presentedRoot, router)
                .show(item: $router.presentedItem,
                      style: router.presentationStyle,
                      content: makePresentedContent)
        }
    }

    private var rootView: some View {
        rootContent
            .navigationDestination(for: Route.self, destination: {
                content($0, router)
            })
    }

    private func makePresentedContent(for item: Route) -> some View {
        guard let root = router.root else { fatalError("Root route must not be nil") }
        let newRouter = Router(root: root, presentingRouter: router)
        return RoutingView(presentedRoot: item, router: newRouter, navigable: router.hasNavigation, content: content)
    }
}

extension View {

    @ViewBuilder
    fileprivate func show<Item, Content>(item: Binding<Item?>,
                                         style: PresentationStyle,
                                         @ViewBuilder content: @escaping (Item) -> Content) -> some View where Item: Identifiable, Content: View {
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
