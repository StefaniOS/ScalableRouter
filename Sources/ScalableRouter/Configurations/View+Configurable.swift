//  Created by Stepan Vardanyan on 16.11.25.

import SwiftUI

extension View {

    @ViewBuilder
    func configure<Route>(for route: Route) -> some View {
        if let route = route as? Configurable {
            self
                .navigationTitle(title: route.navigationTitle)
                .navigationBarTitleDisplayMode(route.navigationBarTitleDisplayMode)
                .navigationBarBackButtonHidden(route.navigationBarBackButtonHidden)
        } else {
            self
        }
    }
}

extension View {

    @ViewBuilder
    nonisolated fileprivate func navigationTitle<S>(title: S?) -> some View where S : StringProtocol {
        if let title {
            self.navigationTitle(title)
        } else {
            self
        }
    }
}
