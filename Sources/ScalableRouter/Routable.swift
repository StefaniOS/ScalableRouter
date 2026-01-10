//  Created by Stepan Vardanyan on 27.11.24.

@MainActor public protocol Routable: Navigable, Presentable, Tabbable { }

@MainActor public protocol Navigable<T> {

    associatedtype T

    var root: T? { get }

    func navigate(to route: T)

    func navigateBack()

    /// Navigates back in the navigation path to the specified `route`.
    ///
    /// - Parameters:
    ///   - route: The target route to navigate back to.
    ///   - fromEnd: Determines which occurrence of `route` to navigate to if there are multiple identical routes in the path.
    ///              - `false` navigates to the **first occurrence**.
    ///              - `true` (default behavior) navigates to the **last occurrence**.
    ///
    /// If the route is not present in the navigation path, an assertion failure is triggered in debug builds.
    /// All routes after the selected occurrence will be removed from the navigation path.
    func navigateBack(to route: T, fromEnd: Bool)

    func navigateToRoot()
}

@MainActor public protocol Presentable<S> {

    associatedtype S

    func show(route: S, style: PresentationStyle, navigable: Bool)

    func dismiss()

    func dismiss(to route: S)

    func dismissAll()

    func close()

    func closeAll()
}

@MainActor public protocol Tabbable {

    var selectedTabIndex: Int? { get }

    func selectTab(at index: Int)
}
