//  Created by Stepan Vardanyan on 23.10.25.

import SwiftUI

@main
struct ExampleApp: App {
    var body: some Scene {
        WindowGroup {
            #if EXAMPLE_1
            BasicExample()
            #elseif EXAMPLE_2
            ConfigurableNavigationExample()
            #elseif EXAMPLE_3
            TabViewExample()
            #endif
        }
    }
}
