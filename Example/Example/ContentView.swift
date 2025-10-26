//  Created by Stepan Vardanyan on 23.10.25.

import SwiftUI
import ScalableRouter

enum Path {
    case welcome
    case home
}

extension Path: Identifiable {
    var id: String { "\(self)" }
}

struct ContentView: View {

    var body: some View {
        RoutingView(router: Router(root: Path.welcome)) { presentedRoute, presentedRouter in
            switch presentedRoute {
            case .welcome:
                Button("Welcome: Show") {
                    presentedRouter.navigate(to: .home)
                }
            case .home:
                Button("Home: Show") {
                    presentedRouter.navigate(to: .welcome)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
