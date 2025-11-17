//  Created by Stepan Vardanyan on 16.11.25.

import SwiftUI

// MARK: Home View

struct HomeView: View {
    let action: () -> Void
    let dismiss: (() -> Void)?

    init(action: @escaping () -> Void,
         dismiss: (() -> Void)? = nil) {
        self.action = action
        self.dismiss = dismiss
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
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("close") {
                    dismiss?()
                }
            }
        }
    }
}
