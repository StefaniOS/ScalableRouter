//  Created by Stepan Vardanyan on 10.12.24.

// MARK: Navigation

public extension Router {

    func navigate(to route: Route) {
        isNavigating = true
        navigationPath.append(route)
    }

    func navigateBack() {
        guard !navigationPath.isEmpty else { return }
        navigationPath.removeLast()
    }

    func navigateBack(to route: Route) {
        guard !navigationPath.isEmpty else { return }
        guard navigationPath.contains(route) else { return }
        while let last = navigationPath.last, last != route {
            navigationPath.removeLast()
        }
    }

    func navigateToRoot() {
        navigationPath = []
    }
}
