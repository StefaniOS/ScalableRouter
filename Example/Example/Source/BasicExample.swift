//  Created by Stepan Vardanyan on 23.10.25.

#if EXAMPLE_1
import SwiftUI
import ScalableRouter

struct BasicExample: View {

    private let router = AppRouter(root: .welcome)

    var body: some View {
        RoutingView(router: router) { route, router in
            switch route {
            case .welcome:
                WelcomeView(viewModel: .init(router: router))
            case .home:
                HomeView {
                    router.navigate(to: .welcome)
                } dismiss: {
                    router.dismiss()
                }
            }
        }
    }
}
#endif // EXAMPLE_1
