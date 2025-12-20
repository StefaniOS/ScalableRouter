//  Created by Stepan Vardanyan on 23.10.25.

import SwiftUI

enum Example: String {
    case basic
    case tab

    static let current: Example = {
        guard let env = ProcessInfo.processInfo.environment["EXAMPLE"] else {
            return .basic
        }
        return Example(rawValue: env) ?? .basic
    }()
}

@main
struct ExampleApp: App {
    var body: some Scene {
        WindowGroup {
            switch Example.current {
            case .basic:
                BasicExample()
            case .tab:
                TabViewExample()
            }
        }
    }
}
