//  Created by Stepan Vardanyan on 19.11.25.

import SwiftUI

// MARK: - EquatableView
struct EquatableView<Route: Hashable, Content: View>: View, @MainActor Equatable {
    private let route: Route
    private let content: () -> Content

    init(route: Route, @ViewBuilder content: @escaping () -> Content) {
        self.route = route
        self.content = content
    }
    
    var body: some View {
        content()
    }

    static func == (lhs: EquatableView<Route, Content>, rhs: EquatableView<Route, Content>) -> Bool {
        lhs.route == rhs.route
    }
}
