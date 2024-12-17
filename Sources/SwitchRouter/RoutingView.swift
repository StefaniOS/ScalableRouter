//
//  Router.swift
//  SwitchRouter
//
//  Created by Stepan Vardanyan on 27.11.24.
//

import SwiftUI

public struct RoutingView<Route, Content>: View where Route: Identifiable, Route: Hashable, Content: View {

    @Bindable
    private var router: Router<Route>

    private let presentedRoot: Route

    private let hasNavigation: Bool

    @ViewBuilder
    private let content: (Route, Router<Route>) -> Content

    fileprivate init(presentedRoot: Route,
                     router: Router<Route>,
                     navigation: Bool,
                     @ViewBuilder content: @escaping (_ route: Route, _ router: Router<Route>) -> Content) {
        _router = Bindable(router)
        self.presentedRoot = presentedRoot
        self.hasNavigation = navigation
        self.content = content
    }

    public init(router: Router<Route>,
                @ViewBuilder content: @escaping (_ route: Route, _ router: Router<Route>) -> Content) {
        _router = Bindable(router)
        self.presentedRoot = router.root
        self.hasNavigation = true
        self.content = content
    }

    public var body: some View {
        let _ = Self._printChanges()
        if hasNavigation {
            NavigationStack(path: $router.navigationPath) {
                rootView
                    .show(item: $router.presentedItem,
                          style: router.presentationStyle,
                          content: makePresentedContent)
            }
        } else {
            content(presentedRoot, router)
                .show(item: $router.presentedItem,
                      style: router.presentationStyle,
                      content: makePresentedContent)
        }
    }

    private var rootView: some View {
        content(presentedRoot, router)
            .navigationDestination(for: Route.self, destination: {
                content($0, router)
            })
    }

    @ViewBuilder
    private func makePresentedContent(for item: Route) -> some View {
        let newRouter = Router(root: router.root, presentingRouter: router)
        RoutingView(presentedRoot: item, router: newRouter, navigation: router.hasNavigation, content: content)
    }
}

private extension View {

    @ViewBuilder
    func show<Item, Content>(item: Binding<Item?>,
                             style: PresentationStyle,
                             @ViewBuilder content: @escaping (Item) -> Content) -> some View where Item: Identifiable, Content: View {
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
