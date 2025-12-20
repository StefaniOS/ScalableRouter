//  Created by Stepan Vardanyan on 23.10.25.

import SwiftUI
import ScalableRouter

struct TabViewExample: View {

    private let router1 = AppRouter(root: .welcome)
    private let router2 = AppRouter(root: .welcome)

    var body: some View {
        TabView {
            makeRoutingView(router: router1)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            makeRoutingView(router: router2)
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(1)
        }
    }

    private func makeRoutingView(router: AppRouter) -> some View {
        RoutingView(router: router) { route, router in
            switch route {
            case .welcome:
                WelcomeView(viewModel: .init(router: router))
            case .home:
                HomeView {
                    router.navigate(to: .welcome)
                } close: {
                    router.close()
                }
            }
        }
    }
}
