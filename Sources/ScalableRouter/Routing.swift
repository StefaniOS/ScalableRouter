//  Created by Stepan Vardanyan on 27.11.24.

public protocol Routing: Navigating, Presenting, TabBarSelecting { }

public protocol Navigating<T> {

    associatedtype T

    var root: T? { get }

    func navigate(to route: T)

    func navigateBack()

    func navigateBack(to route: T)

    func navigateToRoot()
}

public protocol Presenting<S> {

    associatedtype S

    func show(route: S, style: PresentationStyle, navigable: Bool)

    func dismiss()

    func dismiss(to route: S)

    func dismissAll()

    func close()

    func closeAll()
}

public protocol TabBarSelecting {

    var selectedTabIndex: Int? { get }

    func selectTab(at index: Int)
}
