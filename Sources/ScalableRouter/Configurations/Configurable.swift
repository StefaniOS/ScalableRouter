//  Created by Stepan Vardanyan on 14.11.25.

import SwiftUI

public protocol Configurable {
    var navigationTitle: String? { get }
    var navigationBarTitleDisplayMode: NavigationBarItem.TitleDisplayMode { get }
    var navigationBarBackButtonHidden: Bool { get }
}

public extension Configurable {
    var navigationTitle: String? { nil }
    var navigationBarTitleDisplayMode: NavigationBarItem.TitleDisplayMode { .inline }
    var navigationBarBackButtonHidden: Bool { false }
}

extension UIViewController {
    func configure<Route>(for route: Route) -> Self where Route: Configurable {
        navigationItem.title = route.navigationTitle
        navigationItem.largeTitleDisplayMode = route.navigationBarTitleDisplayMode.asLargeTitleDisplayMode()
        navigationItem.hidesBackButton = route.navigationBarBackButtonHidden
        return self
    }
}

private extension NavigationBarItem.TitleDisplayMode {
    func asLargeTitleDisplayMode() -> UINavigationItem.LargeTitleDisplayMode {
        switch self {
        case .automatic:
            return .automatic
        case .large:
            return .always
        case .inline:
            return .never
        @unknown default:
            return .automatic
        }
    }
}
