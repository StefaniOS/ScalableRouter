//  Created by Stepan Vardanyan on 16.11.25.

import SwiftUI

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
