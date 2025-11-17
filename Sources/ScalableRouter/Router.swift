//  Created by Stepan Vardanyan on 28.11.24.

import Foundation
import UIKit

/// A router class that manages navigation and presentation logic for screens.
/// This is a generic class where `Route` represents the type of route used for navigation.
@Observable
public final class Router<Route: Hashable>: Routable {

    /// The root route of the navigation hierarchy.
    public let root: Route?

    /// The navigation path representing the stack of routes in the navigation hierarchy.
    var navigationPath: [Route] = []

    /// A reference to the underlying navigationController of NavigationStack.
    weak var navigationController: UINavigationController?

    /// The currently presented screen's corresponding route, if any.
    var presentedItem: Route?

    /// The style in which the presented screen is displayed.
    var presentationStyle: PresentationStyle = .sheet

    /// A flag indicating whether the presented screen has a navigation stack.
    var hasNavigation: Bool = true

    /// A reference to the router instance that is presenting the current screen.
    /// This establishes a parent-child relationship between routers.
    weak var presentingRouter: Router?

    /// A flag indicating whether a navigation push (or route transition) is currently in progress.
    /// This can be used to prevent multiple simultaneous navigations or to trigger UI updates
    /// while the navigation animation is running.
    var isNavigating: Bool = false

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
