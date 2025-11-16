//  Created by Stepan Vardanyan on 16.11.25.

import ScalableRouter

typealias AppRouter = Router<AppPath>

enum AppPath: Identifiable {
    case welcome
    case home

    var id: String { "\(self)" }
}
