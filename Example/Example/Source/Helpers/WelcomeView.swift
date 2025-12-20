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

    func onNavigateBack() {
        router.navigateBack()
    }

    func onNext() {
        router.navigate(to: .home)
    }

    func onShowWelcome() {
        router.show(route: .welcome, style: .fullscreen)
    }

    func onShowHome() {
        router.show(route: .home)
    }

    func onDismiss() {
        router.dismiss()
    }
}

struct WelcomeView: View {

    let viewModel: WelcomeViewModel

    init(viewModel: WelcomeViewModel) {
        print("INIT: Welcome \(Date().timeIntervalSince1970)")
        self.viewModel = viewModel
    }

    var body: some View {
        ZStack {
            Color.green.opacity(0.3).ignoresSafeArea()

            VStack {
                HStack {
                    Button("Back") {
                        viewModel.onNavigateBack()
                    }

                    Button("Next") {
                        viewModel.onNext()
                    }
                }

                Button("Show Home") {
                    viewModel.onShowHome()
                }

                Button("Show Welcome") {
                    viewModel.onShowWelcome()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("close", systemImage: "xmark") {
                    viewModel.onDismiss()
                }
            }
        }
    }
}
