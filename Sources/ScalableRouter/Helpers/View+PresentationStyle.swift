//  Created by Stepan Vardanyan on 19.11.25.

import SwiftUI

extension View {

    @ViewBuilder
    func showFullScreen<Item, Content>(
        item: Binding<Item?>,
        @ViewBuilder content: @escaping (Item) -> Content
    ) -> some View where Item: Hashable, Content: View {
        let wrappedItem = wrap(item)
        fullScreenCover(item: wrappedItem) { wrapper in
            content(wrapper.value)
        }
    }

    @ViewBuilder
    func showSheet<Item, Content>(
        item: Binding<Item?>,
        @ViewBuilder content: @escaping (Item) -> Content
    ) -> some View where Item: Hashable, Content: View {
        let wrappedItem = wrap(item)
        sheet(item: wrappedItem) { wrapper in
            content(wrapper.value)
        }
    }
}

// MARK: - Internal helper

extension View {
    private func wrap<Item: Hashable>(_ item: Binding<Item?>) -> Binding<IdentifiableWrapper<Item>?> {
        Binding<IdentifiableWrapper<Item>?>(
            get: { item.wrappedValue.map { IdentifiableWrapper(value: $0) } },
            set: { wrapper in item.wrappedValue = wrapper?.value }
        )
    }
}
