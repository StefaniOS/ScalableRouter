//
//  Router.swift
//  SwitchRouter
//
//  Created by Stepan Vardanyan on 27.11.24.
//

import SwiftUI

public struct RoutingView<Route, Content>: View where Route: Identifiable, Route: Hashable, Content: View {

    @Binding var router: Router<Route>

    private let root: Route

    @ViewBuilder private let content: (Route, Router<Route>) -> Content

    public init(root: Route, router: Binding<Router<Route>>,
                @ViewBuilder content: @escaping (_ route: Route, _ router: Router<Route>) -> Content) {
        _router = router
        self.root = root
        self.content = content
    }

    public var body: some View {
        NavigationStack(path: $router.navigationPath) {
            rootView
                .show(item: $router.presentedItem,
                      isFullScreen: router.isFullScreen,
                      content: {
                    let newRouter = Router(root: router.root, presentingRouter: router)
                    RoutingView(root: $0, router: .constant(newRouter), content: content)
                })
        }
    }

    private var rootView: some View {
        content(root, router)
            .navigationDestination(for: Route.self, destination: {
                content($0, router)
            })
    }
}

private extension View {

    @ViewBuilder
    func show<Item, Content>(item: Binding<Item?>,
                             isFullScreen: Bool,
                             @ViewBuilder content: @escaping (Item) -> Content) -> some View where Item: Identifiable, Content: View {
        if isFullScreen {
            #if !os(macOS)
            fullScreenCover(item: item, content: content)
            #endif
        } else {
            sheet(item: item, content: content)
        }
    }
}
