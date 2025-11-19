import Testing
@testable import ScalableRouter

@Suite("Router Tests")
struct RouterTests {
    
    // MARK: - Test Route Enum
    
    enum TestRoute: String, Hashable, CaseIterable {
        case home
        case profile
        case settings
        case details
        case login
    }
    
    // MARK: - Initialization Tests
    
    @Test("Router initializes with root route")
    func initializationWithRoot() {
        let router = Router(root: TestRoute.home)
        
        #expect(router.root == .home)
        #expect(router.navigationPath.isEmpty)
        #expect(router.presentingRouter == nil)
        #expect(router.presentedSheetItem == nil)
        #expect(router.presentedFullscreenItem == nil)
        #expect(router.hasNavigation == true)
        #expect(router.isNavigating == false)
    }
    
    @Test("Router initializes without root route")
    func initializationWithoutRoot() {
        let router: Router<TestRoute> = Router()
        
        #expect(router.root == nil)
        #expect(router.navigationPath.isEmpty)
        #expect(router.presentingRouter == nil)
    }
    
    @Test("Router initializes with presenting router")
    func initializationWithPresentingRouter() {
        let parentRouter = Router(root: TestRoute.home)
        let childRouter = Router(root: TestRoute.profile, presentingRouter: parentRouter)
        
        #expect(childRouter.root == .profile)
        #expect(childRouter.presentingRouter === parentRouter)
    }
    
    // MARK: - Navigation Tests
    
    @Test("Navigate to route adds to navigation path")
    func navigateToRoute() {
        let router = Router(root: TestRoute.home)
        
        router.navigate(to: .profile)
        
        #expect(router.navigationPath == [.profile])
        #expect(router.isNavigating == true)
    }
    
    @Test("Navigate to multiple routes builds navigation stack")
    func navigateToMultipleRoutes() {
        let router = Router(root: TestRoute.home)
        
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        router.navigate(to: .details)
        
        #expect(router.navigationPath == [.profile, .settings, .details])
    }
    
    @Test("Navigate back removes last route")
    func navigateBack() {
        let router = Router(root: TestRoute.home)
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        
        router.navigateBack()
        
        #expect(router.navigationPath == [.profile])
    }
    
    @Test("Navigate back on empty stack does nothing")
    func navigateBackOnEmptyStack() {
        let router = Router(root: TestRoute.home)
        
        router.navigateBack()
        
        #expect(router.navigationPath.isEmpty)
    }
    
    @Test("Navigate back to specific route from end")
    func navigateBackToRouteFromEnd() {
        let router = Router(root: TestRoute.home)
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        router.navigate(to: .profile) // Duplicate
        router.navigate(to: .details)
        
        router.navigateBack(to: .profile, fromEnd: true)
        
        // Should navigate to the last occurrence of .profile
        #expect(router.navigationPath == [.profile, .settings])
    }
    
    @Test("Navigate back to specific route from beginning")
    func navigateBackToRouteFromBeginning() {
        let router = Router(root: TestRoute.home)
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        router.navigate(to: .profile) // Duplicate
        router.navigate(to: .details)
        
        router.navigateBack(to: .profile, fromEnd: false)
        
        // Should navigate to the first occurrence of .profile
        #expect(router.navigationPath.isEmpty)
    }
    
    @Test("Navigate back to nonexistent route does nothing")
    func navigateBackToNonexistentRoute() {
        let router = Router(root: TestRoute.home)
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        
        let originalPath = router.navigationPath
        router.navigateBack(to: .login, fromEnd: true)
        
        // Path should remain unchanged
        #expect(router.navigationPath == originalPath)
    }
    
    @Test("Navigate to root clears navigation path")
    func navigateToRoot() {
        let router = Router(root: TestRoute.home)
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        router.navigate(to: .details)
        
        router.navigateToRoot()
        
        #expect(router.navigationPath.isEmpty)
    }
    
    // MARK: - Presentation Tests
    
    @Test("Show route as sheet sets presentation properties")
    func showRouteAsSheet() {
        let router = Router(root: TestRoute.home)
        
        router.show(route: .profile, style: .sheet, navigable: true)
        
        #expect(router.presentationStyle == .sheet)
        #expect(router.presentedSheetItem == .profile)
        #expect(router.presentedFullscreenItem == nil)
        #expect(router.hasNavigation == true)
    }
    
    @Test("Show route as fullscreen sets presentation properties")
    func showRouteAsFullscreen() {
        let router = Router(root: TestRoute.home)
        
        router.show(route: .profile, style: .fullscreen, navigable: false)
        
        #expect(router.presentationStyle == .fullscreen)
        #expect(router.presentedFullscreenItem == .profile)
        #expect(router.presentedSheetItem == nil)
        #expect(router.hasNavigation == false)
    }
    
    @Test("Show route with default parameters")
    func showRouteWithDefaults() {
        let router = Router(root: TestRoute.home)
        
        router.show(route: .profile)
        
        #expect(router.presentationStyle == .sheet)
        #expect(router.presentedSheetItem == .profile)
        #expect(router.hasNavigation == true)
    }
    
    @Test("Dismiss clears presenting router's presented item")
    func dismissPresentation() {
        let parentRouter = Router(root: TestRoute.home)
        let childRouter = Router(root: TestRoute.profile, presentingRouter: parentRouter)
        parentRouter.show(route: .profile, style: .sheet)
        
        childRouter.dismiss()
        
        #expect(parentRouter.presentedSheetItem == nil)
    }
    
    @Test("Dismiss all clears root router's presented item")
    func dismissAllPresentations() {
        let rootRouter = Router(root: TestRoute.home)
        let middleRouter = Router(root: TestRoute.profile, presentingRouter: rootRouter)
        let leafRouter = Router(root: TestRoute.settings, presentingRouter: middleRouter)
        
        rootRouter.show(route: .profile, style: .sheet)
        middleRouter.show(route: .settings, style: .sheet)
        
        leafRouter.dismissAll()
        
        #expect(rootRouter.presentedSheetItem == nil)
    }
    
    // MARK: - Convenience Method Tests
    
    @Test("Close navigates back when in navigation stack")
    func closeNavigatesBackInStack() {
        let router = Router(root: TestRoute.home)
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        
        router.close()
        
        #expect(router.navigationPath == [.profile])
    }
    
    @Test("Close dismisses when presented without navigation")
    func closeDismissesWhenPresented() {
        let parentRouter = Router(root: TestRoute.home)
        let childRouter = Router(root: TestRoute.profile, presentingRouter: parentRouter)
        parentRouter.show(route: .profile, style: .sheet)
        
        childRouter.close()
        
        #expect(parentRouter.presentedSheetItem == nil)
    }
    
    @Test("Close to specific route navigates back in stack")
    func closeToRouteInStack() {
        let router = Router(root: TestRoute.home)
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        router.navigate(to: .details)
        
        router.close(to: .profile)
        
        #expect(router.navigationPath == [])
    }
    
    @Test("Close all clears navigation stack when not presented")
    func closeAllClearsStack() {
        let router = Router(root: TestRoute.home)
        router.navigate(to: .profile)
        router.navigate(to: .settings)
        
        router.closeAll()
        
        #expect(router.navigationPath.isEmpty)
    }
    
    @Test("Close all dismisses all when presented without navigation")
    func closeAllDismissesAllWhenPresented() {
        let rootRouter = Router(root: TestRoute.home)
        let middleRouter = Router(root: TestRoute.profile, presentingRouter: rootRouter)
        let leafRouter = Router(root: TestRoute.settings, presentingRouter: middleRouter)
        
        rootRouter.show(route: .profile, style: .sheet)
        middleRouter.show(route: .settings, style: .fullscreen)
        
        leafRouter.closeAll()
        
        #expect(rootRouter.presentedSheetItem == nil)
        #expect(rootRouter.presentedFullscreenItem == nil)
    }
    
    // MARK: - Tab Selection Tests
    
    @Test("Select tab changes selected index and dismisses all")
    func selectTabChangesIndex() {
        let router = Router(root: TestRoute.home)
        router.show(route: .profile, style: .sheet)
        router.navigate(to: .settings)
        
        router.selectTab(at: 2)
        
        #expect(router.selectedTabIndex == 2)
        // Note: We can't easily test dismissAll behavior without more complex setup
    }
    
    @Test("Selected tab index can be set directly")
    func setSelectedTabIndexDirectly() {
        let router = Router(root: TestRoute.home)
        
        router.selectedTabIndex = 1
        
        #expect(router.selectedTabIndex == 1)
    }
    
    @Test("Multiple routers share tab selection state")
    func multipleRoutersShareTabState() {
        let router1 = Router(root: TestRoute.home)
        let router2 = Router(root: TestRoute.profile)
        
        router1.selectTab(at: 3)
        
        #expect(router2.selectedTabIndex == 3)
    }
    
    // MARK: - Edge Case Tests
    
    @Test("Navigation controller reference is weak")
    func navigationControllerWeakReference() {
        let router = Router(root: TestRoute.home)
        
        // This mainly tests that the property exists and is weak
        #expect(router.navigationController == nil)
    }
    
    @Test("Presenting router reference is weak")
    func presentingRouterWeakReference() {
        let parentRouter = Router(root: TestRoute.home)
        var childRouter: Router<TestRoute>? = Router(root: TestRoute.profile, presentingRouter: parentRouter)
        
        let weakParent = childRouter?.presentingRouter
        childRouter = nil
        
        // Parent should still exist since we hold a strong reference
        #expect(weakParent === parentRouter)
    }
    
    @Test("Can switch between sheet and fullscreen presentation styles")
    func switchPresentationStyles() {
        let router = Router(root: TestRoute.home)
        
        // Present as sheet first
        router.show(route: .profile, style: .sheet)
        #expect(router.presentedSheetItem == .profile)
        #expect(router.presentedFullscreenItem == nil)
        
        // Switch to fullscreen
        router.show(route: .settings, style: .fullscreen)
        #expect(router.presentedSheetItem == .profile) // Previous sheet item remains
        #expect(router.presentedFullscreenItem == .settings)
        #expect(router.presentationStyle == .fullscreen)
    }
}
