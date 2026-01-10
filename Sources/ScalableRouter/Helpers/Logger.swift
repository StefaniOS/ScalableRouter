//  Created by Stepan Vardanyan on 16.11.25.

import OSLog

extension OSLogType {

    static let warning: Self = .default

    var emoji: String {
        switch self {
        case .default, .warning: return "⚠️"
        case .error: return "‼️"
        case .fault: return "❌"
        default: return "ℹ️"
        }
    }
}

extension Logger {

    nonisolated static func log(level: OSLogType, _ message: String) {
        let logger = Logger(subsystem: "ScalableRouter", category: "Routing")
        logger.log(level: level, "\(level.emoji) \(message)")
    }
}
