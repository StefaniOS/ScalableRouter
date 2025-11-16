//  Created by Stepan Vardanyan on 23.10.25.

#if EXAMPLE_2 || EXAMPLE_3
import SwiftUI
import ScalableRouter

extension AppPath: Configurable {
    var navigationTitle: String? {
        "\(self)".capitalized
    }

    var navigationBarBackButtonHidden: Bool {
        false
    }

    var navigationBarTitleDisplayMode: NavigationBarItem.TitleDisplayMode {
        .large
    }
}

struct ConfigurableNavigationExample: View {

    private let router = AppRouter(root: .welcome)

    var body: some View {
        RoutingView(router: router) { route, router in
            switch route {
            case .welcome:
                WelcomeView(viewModel: .init(router: router))
            case .home:
                HomeView {
                    router.navigate(to: .welcome)
                }
            }
        }
    }
}
#endif // EXAMPLE_2
