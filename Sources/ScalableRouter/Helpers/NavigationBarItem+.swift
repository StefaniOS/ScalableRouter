//  Created by Stepan Vardanyan on 16.11.25.

import SwiftUI

extension NavigationBarItem.TitleDisplayMode {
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
