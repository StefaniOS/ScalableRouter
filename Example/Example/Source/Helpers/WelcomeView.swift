//  Created by Stepan Vardanyan on 16.11.25.

import SwiftUI
import ScalableRouter

// MARK: Home View

@Observable
final class WelcomeViewModel {
    private let router: AppRouter

    init(router: AppRouter) {
        self.router = router
    }

    func onNavigate() {
        router.navigate(to: .home)
    }

    func onShow() {
        router.show(route: .home)
    }
}

struct WelcomeView: View {

    let viewModel: WelcomeViewModel

    init(viewModel: WelcomeViewModel) {
        print("INIT: Welcome \(Date().timeIntervalSince1970)")
        self.viewModel = viewModel
    }

    var body: some View {
        VStack {
            Button("Next") {
                viewModel.onNavigate()
            }
            .font(.title)

            Button("Show") {
                viewModel.onShow()
            }
            .font(.title)
        }
    }
}
