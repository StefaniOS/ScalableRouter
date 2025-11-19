//  Created by Stepan Vardanyan on 10.12.24.

// MARK: Presentation

public extension Router {

    func show(route: Route, style: PresentationStyle = .sheet, navigable: Bool = true) {
        hasNavigation = navigable
        presentationStyle = style
        presentedItem = route
    }

    func dismiss() {
        presentingRouter?.presentedItem = nil
    }

    func dismiss(to route: Route) {
        let rootRouter = router(for: route, currentRouter: self)
        rootRouter?.presentedItem = nil
    }

    func dismissAll() {
        let rootRouter = rootRouter(self)
        rootRouter?.presentedItem = nil
    }
}

// MARK: Convenience Methods

public extension Router {

    func close(to route: Route) {
        if presentingRouter?.presentedItem != nil && navigationPath.isEmpty {
            dismiss(to: route)
        } else {
            navigateBack(to: route)
        }
    }

    func close() {
        if presentingRouter?.presentedItem != nil && navigationPath.isEmpty {
            dismiss()
        } else {
            navigateBack()
        }
    }

    func closeAll() {
        if presentingRouter?.presentedItem != nil && navigationPath.isEmpty {
            dismissAll()
        } else {
            navigateToRoot()
        }
    }
}

/// Presentation-related helpers and computed properties for `Router`.
///
/// - Important: The value of `presentedItem` is entirely dependent on
///   `presentationStyle`. Accessing or mutating it will forward to the
///   appropriate backing storage (sheet or fullscreen) based on the current
///   style.
extension Router {

    // MARK: - Presented item computed property

    /// The route of the currently presented screen, if any.
    ///
    /// This computed property provides a single access point to the presented
    /// route regardless of the active `presentationStyle`:
    /// - When the style is `.sheet`, it proxies to `presentedSheetItem`.
    /// - When the style is `.fullscreen`, it proxies to `presentedFullscreenItem`.
    /// - When there is no style (`nil`), it returns `nil` on get and clears the
    ///   fullscreen backing store on set.
    ///
    /// - Note: Callers should ensure `presentationStyle` is set appropriately
    ///   before reading or writing this property.
    private var presentedItem: Route? {
        get {
            switch presentationStyle {
            case .some(.sheet):
                return presentedSheetItem
            case .some(.fullscreen):
                return presentedFullscreenItem
            case .none:
                return nil
            }
        }
        set {
            switch presentationStyle {
            case .some(.sheet):
                presentedSheetItem = newValue
            case .some(.fullscreen):
                presentedFullscreenItem = newValue
            case .none:
                presentedFullscreenItem = nil
            }
        }
    }

    /// Walks up the presentation chain to find the root-most router.
    ///
    /// - Parameter router: The router to start from. If `nil`, returns `nil`.
    /// - Returns: The top-most presenting router in the chain, or the input
    ///   router if it has no presenter.
    private func rootRouter(_ router: Router?) -> Router? {
        guard router?.presentingRouter != nil else { return router }

        return rootRouter(router?.presentingRouter)
    }

    /// Finds the router that is currently presenting the given route, starting
    /// from `currentRouter` and walking up the presenter chain.
    ///
    /// - Parameters:
    ///   - presentedRoute: The route to search for.
    ///   - currentRouter: The router to start the search from.
    /// - Returns: The router whose presenter is showing `presentedRoute`, or
    ///   `nil` if it cannot be found.
    ///
    /// - Note: Triggers an assertion failure in debug builds if the search
    ///   reaches the top of the chain without finding a match.
    private func router(for presentedRoute: Route?, currentRouter: Router?) -> Router? {
        guard currentRouter != nil else {
            assertionFailure("\(presentedRoute.debugDescription) is not presented.")
            return nil
        }
        guard currentRouter?.presentingRouter?.presentedItem != presentedRoute else { return currentRouter }

        return router(for: presentedRoute, currentRouter: currentRouter?.presentingRouter)
    }
}
