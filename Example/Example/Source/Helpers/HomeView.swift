//  Created by Stepan Vardanyan on 16.11.25.

import SwiftUI

// MARK: Home View

struct HomeView: View {
    let action: () -> Void
    let close: (() -> Void)?

    init(action: @escaping () -> Void,
         close: (() -> Void)? = nil) {
        self.action = action
        self.close = close
        print("INIT: Home \(Date().timeIntervalSince1970)")
    }

    var body: some View {
        ZStack {
            Color.red.opacity(0.3).ignoresSafeArea()

            HStack {
                Button("Back") {
                    close?()
                }

                Button("Next") {
                    action()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done", systemImage: "checkmark") {
                    close?()
                }
            }
        }
    }
}
