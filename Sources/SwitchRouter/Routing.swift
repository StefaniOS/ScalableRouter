//
//  Routable.swift
//  SwitchRouter
//
//  Created by Stepan Vardanyan on 27.11.24.
//

public protocol Routing: Navigating, Presenting { }

public protocol Navigating<T> {

    associatedtype T

    func navigate(to route: T)

    func navigateBack()

    func navigateToRoot()
}

public protocol Presenting<S> {

    associatedtype S

    func show(route: S, fullScreen: Bool)

    func dismiss()

    func dismiss(to route: S)

    func dismissAll()

    func close()

    func closeAll()
}

public extension Presenting {

    func show(route: S, fullScreen: Bool) {
        show(route: route, fullScreen: fullScreen)
    }
}
