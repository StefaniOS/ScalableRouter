//  Created by Stepan Vardanyan on 16.11.25.

import SwiftUI

/// Defines the style for presenting a screen.
public enum PresentationStyle {
    case fullscreen
    case sheet
}

/// A wrapper that makes any Hashable type Identifiable
private struct IdentifiableWrapper<T: Hashable>: Identifiable {
    let value: T
    var id: T { value }
}

extension View {
    @ViewBuilder
    func show<Item, Content>(
        item: Binding<Item?>,
        style: PresentationStyle,
        @ViewBuilder content: @escaping (Item) -> Content
    ) -> some View where Item: Hashable, Content: View {
        let wrappedItem = Binding<IdentifiableWrapper<Item>?>(
            get: {
                item.wrappedValue.map { IdentifiableWrapper(value: $0) }
            },
            set: { wrapper in
                item.wrappedValue = wrapper?.value
            }
        )
        
        switch style {
        case .fullscreen:
            #if !os(macOS)
            fullScreenCover(item: wrappedItem) { wrapper in
                content(wrapper.value)
            }
            #endif
        case .sheet:
            sheet(item: wrappedItem) { wrapper in
                content(wrapper.value)
            }
        }
    }
}
