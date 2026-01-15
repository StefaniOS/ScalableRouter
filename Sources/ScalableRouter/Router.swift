//  Created by Stepan Vardanyan on 28.11.24.

import SwiftUI

/// A router class that manages navigation and presentation logic for screens.
/// This is a generic class where `Route` represents the type of route used for navigation.
@MainActor @preconcurrency
public final class Router<Route: Hashable>: ObservableObject, @MainActor Routable {

    /// The root route of the navigation hierarchy.
    public let root: Route?

    /// The navigation path representing the stack of routes in the navigation hierarchy.
    @Published var navigationPath: [Route] = []

    /// Presentation items
    @Published var presentedSheetItem: Route?
    @Published var presentedFullscreenItem: Route?

    /// The style in which the presented screen is displayed.
    var presentationStyle: PresentationStyle?

    /// A flag indicating whether the presented screen has a navigation stack.
    var hasNavigation: Bool = true

    /// A reference to the router instance that is presenting the current screen.
    /// This establishes a parent-child relationship between routers.
    weak var presentingRouter: Router?

    /// Private initializer for internal use, allowing configuration of the root route
    /// and the reference to the presenting router.
    /// - Parameters:
    ///   - root: The root route for the router.
    ///   - presentingRouter: The parent router presenting this one, if any.
    init(root: Route, presentingRouter: Router? = nil) {
        self.root = root
        self.presentingRouter = presentingRouter
    }

    /// Public initializer to create a router with only a root route.
    /// - Parameter root: The root route for the router.
    public init(root: Route) {
        self.root = root
        self.presentingRouter = nil
    }

    /// Public initializer to create a router with no root.
    public init () {
        self.root = nil
        self.presentingRouter = nil
    }
}
