//
//  StackModulesShim.swift
//  BidMachineAdMobAdapter (local SPM vendor)
//
//  The upstream CocoaPods adapter depended on the `StackModules` pod (a public
//  transitive dependency of the `BidMachine` pod) solely for the
//  `UIViewController.stk_topPresented` helper, used to find the controller to
//  present full-screen ads from.
//
//  The SPM `BidMachine` product (github.com/bidmachine/BidMachine-SPM) ships a
//  single monolithic `BidMachine.xcframework` and does NOT expose a separate
//  `StackModules` module — so `import StackModules` cannot resolve under SPM.
//
//  This shim reimplements only the one symbol the adapter actually uses. It is
//  intentionally minimal and behaviorally equivalent to "top-most presented VC
//  from the key window's root".
//

#if canImport(UIKit)
import UIKit

extension UIViewController {

    /// Top-most presented view controller, resolved from the foreground-active
    /// window scene's key window. Mirrors the `StackModules` helper the upstream
    /// CocoaPods adapter relied on.
    static var stk_topPresented: UIViewController? {
        guard let root = keyWindowRoot else { return nil }
        return root.stk_topMostPresented
    }

    private static var keyWindowRoot: UIViewController? {
        let scenes = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }

        // Prefer the foreground-active scene's key window.
        let activeKeyWindow = scenes
            .first { $0.activationState == .foregroundActive }?
            .windows.first { $0.isKeyWindow }

        let anyKeyWindow = scenes
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }

        return (activeKeyWindow ?? anyKeyWindow)?.rootViewController
    }

    private var stk_topMostPresented: UIViewController {
        if let presented = presentedViewController {
            return presented.stk_topMostPresented
        }
        if let nav = self as? UINavigationController,
           let visible = nav.visibleViewController {
            return visible.stk_topMostPresented
        }
        if let tab = self as? UITabBarController,
           let selected = tab.selectedViewController {
            return selected.stk_topMostPresented
        }
        return self
    }
}
#endif
