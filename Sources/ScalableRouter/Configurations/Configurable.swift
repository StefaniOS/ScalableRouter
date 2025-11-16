//  Created by Stepan Vardanyan on 14.11.25.

import SwiftUI

public protocol Configurable {
    var navigationTitle: String? { get }
    var navigationBarTitleDisplayMode: NavigationBarItem.TitleDisplayMode { get }
    var navigationBarBackButtonHidden: Bool { get }
}

public extension Configurable {
    var navigationTitle: String? { nil }
    var navigationBarTitleDisplayMode: NavigationBarItem.TitleDisplayMode { .automatic }
    var navigationBarBackButtonHidden: Bool { false }
}
