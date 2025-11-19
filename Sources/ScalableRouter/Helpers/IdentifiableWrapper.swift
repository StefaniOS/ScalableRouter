//  Created by Stepan Vardanyan on 19.11.25.

/// A wrapper that makes any Hashable type Identifiable
struct IdentifiableWrapper<T: Hashable>: Identifiable {
    let value: T
    var id: T { value }
}
