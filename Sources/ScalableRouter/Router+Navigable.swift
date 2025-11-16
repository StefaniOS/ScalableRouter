//  Created by Stepan Vardanyan on 10.12.24.

import os.log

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

    func navigateBack(to route: Route, fromEnd: Bool = true) {
        guard !navigationPath.isEmpty else { return }
        let index: Int?
        if fromEnd {
            index = navigationPath.lastIndex(of: route)
        } else {
            index = navigationPath.firstIndex(of: route)
        }

        guard let index else {
            Logger.log(level: .warning, "Cannot navigate back to a route that is not currently in the navigation stack.")
            return
        }
        navigationPath.removeSubrange(index..<navigationPath.count)
    }

    func navigateToRoot() {
        navigationPath = []
    }
}
