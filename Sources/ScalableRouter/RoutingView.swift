//  Created by Stepan Vardanyan on 27.11.24.

import SwiftUI

@available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
public struct RoutingView<Route, Content>: View where Route: Hashable, Content: View {

    @ObservedObject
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
        _router = ObservedObject(wrappedValue: router)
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
        _router = ObservedObject(wrappedValue: router)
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
        NavigationStack(path: $router.navigationPath) {
            rootContent
                .navigationDestination(for: Route.self) { route in
                    EquatableView(route: route) {
                        content(route, router)
                    }
                    .id(route)
                }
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
