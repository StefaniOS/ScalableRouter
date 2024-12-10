//
//  Router+Routing.swift
//  switch-router
//
//  Created by Stepan Vardanyan on 10.12.24.
//

/// Defines the presentation style for a screen.
public enum PresentationStyle {
    case fullscreen
    case sheet
}

// MARK: Presentation

public extension Router {

    func show(route: Route, style: PresentationStyle = .sheet, navigation: Bool = true) {
        hasNavigation = navigation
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
            navigate(to: route)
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
