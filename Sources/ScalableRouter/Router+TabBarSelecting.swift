//  Created by Stepan Vardanyan on 10.12.24.

import Foundation

private final class TabBarRouter: @unchecked Sendable {

    static let shared = TabBarRouter()

    private init() {}

    var selectedTabIndex: Int?
}

// MARK: TabBarSelecting

extension Router {

    public var selectedTabIndex: Int? {
        get { TabBarRouter.shared.selectedTabIndex }
        set { TabBarRouter.shared.selectedTabIndex = newValue; dismissAll() }
    }

    public func selectTab(at index: Int) {
        selectedTabIndex = index
    }
}
