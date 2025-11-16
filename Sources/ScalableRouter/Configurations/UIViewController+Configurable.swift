//  Created by Stepan Vardanyan on 16.11.25.

import UIKit

extension UIViewController {
    func configure<Route>(for route: Route) -> Self {
        guard let route = route as? Configurable else { return self }

        // Navigation Title
        navigationItem.title = route.navigationTitle

        // LargeTitle
        navigationItem.largeTitleDisplayMode = route.navigationBarTitleDisplayMode.asLargeTitleDisplayMode()

        // Back Button
        navigationItem.hidesBackButton = route.navigationBarBackButtonHidden

        return self
    }
}
