//  Created by Stepan Vardanyan on 16.11.25.

import SwiftUI

/// Defines the style for presenting a screen.
public enum PresentationStyle {
    case fullscreen
    case sheet
}

extension View {
    @ViewBuilder
    func show<Item, Content>(
        item: Binding<Item?>,
        style: PresentationStyle,
        @ViewBuilder content: @escaping (Item) -> Content
    ) -> some View where Item: Identifiable, Content: View {
        switch style {
        case .fullscreen:
            #if !os(macOS)
            fullScreenCover(item: item, content: content)
            #endif
        case .sheet:
            sheet(item: item, content: content)
        }
    }
}
