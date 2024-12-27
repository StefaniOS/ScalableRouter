//
//  Router+Navigation.swift
//  ScalableRouter
//
//  Created by Stepan Vardanyan on 10.12.24.
//

// MARK: Navigation

public extension Router {

    func navigate(to route: Route) {
        navigationPath.append(route)
    }

    func navigateBack() {
        guard !navigationPath.isEmpty else { return }
        navigationPath.removeLast()
    }

    func navigateToRoot() {
        navigationPath = []
    }
}
