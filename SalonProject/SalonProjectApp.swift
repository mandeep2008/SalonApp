//
//  SalonProjectApp.swift
//  SalonProject
//
//  Created by Prabh on 10/02/26.
//

import SwiftUI
import IQKeyboardManagerSwift


@main
struct SalonProjectApp: App {
    @StateObject private var appState = AppStateManager()

    
    init(){
        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.enableAutoToolbar = true
        IQKeyboardManager.shared.resignOnTouchOutside = true
        IQKeyboardManager.shared.keyboardDistance = 10
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                RootView()
                    .environmentObject(appState)
            }
        }
    }
}



//class AppDelegate: NSObject, UIApplicationDelegate {
//
//    func application(
//        _ application: UIApplication,
//        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
//    ) -> Bool {
//
//        IQKeyboardManager.shared.enable = true
//        IQKeyboardManager.shared.enableAutoToolbar = true
//        IQKeyboardManager.shared.shouldResignOnTouchOutside = true
//
//        // Optional but recommended
//        IQKeyboardManager.shared.keyboardDistanceFromTextField = 10
//
//        return true
//    }
//}
