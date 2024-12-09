//
//  Router.swift
//  SwitchRouter
//
//  Created by Stepan Vardanyan on 28.11.24.
//

import Foundation

@Observable
public final class Router<Route: Hashable>: Routing {

    public let root: Route

    var navigationPath: [Route] = []

    var presentedItem: Route?

    var isFullScreen: Bool = false

    weak var presentingRouter: Router?

    init(root: Route, presentingRouter: Router? = nil) {
        self.root = root
        self.presentingRouter = presentingRouter
    }

    public init(root: Route) {
        self.root = root
        self.presentingRouter = nil
    }
}

// MARK: Helper Methods

extension Router {

    private func rootRouter(_ router: Router?) -> Router? {
        guard router?.presentingRouter != nil else { return router }

        return rootRouter(router?.presentingRouter)
    }

    private func router(for presentedRoute: Route?, currentRouter: Router?) -> Router? {
        guard currentRouter != nil else {
            assertionFailure("\(presentedRoute.debugDescription) is not presented.")
            return nil
        }
        guard currentRouter?.presentedItem != presentedRoute else { return currentRouter }

        return router(for: presentedRoute, currentRouter: currentRouter?.presentingRouter)
    }
}

// MARK: Navigation

extension Router {

    public func navigate(to route: Route) {
        navigationPath.append(route)
    }

    public func navigateBack() {
        guard !navigationPath.isEmpty else { return }
        navigationPath.removeLast()
    }

    public func navigateToRoot() {
        navigationPath = []
    }
}

// MARK: Presentation

extension Router {

    public func show(route: Route, fullScreen: Bool = false) {
        isFullScreen = fullScreen
        presentedItem = route
    }

    public func dismiss() {
        presentingRouter?.presentedItem = nil
    }

    public func dismiss(to route: Route) {
        let rootRouter = router(for: route, currentRouter: self)
        rootRouter?.presentedItem = nil
    }

    public func dismissAll() {
        let rootRouter = rootRouter(self)
        rootRouter?.presentedItem = nil
    }
}

// MARK: Convenience Methods

extension Router {

    func close(to route: Route) {
        if presentingRouter?.presentedItem != nil && navigationPath.isEmpty {
            dismiss(to: route)
        } else {
            navigate(to: route)
        }
    }

    public func close() {
        if presentingRouter?.presentedItem != nil && navigationPath.isEmpty {
            dismiss()
        } else {
            navigateBack()
        }
    }

    public func closeAll() {
        if presentingRouter?.presentedItem != nil && navigationPath.isEmpty {
            dismissAll()
        } else {
            navigateToRoot()
        }
    }
}
