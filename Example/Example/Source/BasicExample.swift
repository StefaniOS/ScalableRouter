//  Created by Stepan Vardanyan on 23.10.25.

import SwiftUI
import ScalableRouter

enum Path {
    case welcome
    case home
}

typealias AppRouter = Router<Path>

extension Path: Identifiable {
    var id: String { "\(self)" }
}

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
                }
            }
        }
    }
}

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
//        let _ = print("INIT: Welcome Body \(Date().timeIntervalSince1970)")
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

// MARK: Home View

struct HomeView: View {
    let action: () -> Void

    init(action: @escaping () -> Void) {
        self.action = action
        print("INIT: Home \(Date().timeIntervalSince1970)")
    }

    var body: some View {
        ZStack {
            Color.red.ignoresSafeArea()
            Button("Next") {
                action()
            }
            .font(.title)
        }
    }
}
