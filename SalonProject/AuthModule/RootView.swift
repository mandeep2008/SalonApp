//
//  RootView.swift
//  SalonProject
//
//  Created by Prabh on 12/02/26.
//

import Foundation
import SwiftUI


struct RootView:View{
    @StateObject private var toastManager = ToastManager.shared
    @EnvironmentObject var appState: AppStateManager
    
    var body: some View{
        VStack{
            
            switch appState.currentAppState {
            case .login:
                NavigationStack{
                    LoginView()
                }
            case .home:
                TabBarView()
            }
           
        }
        .environmentObject(toastManager)
        .overlay {
                  Group {
                      if toastManager.showToast,
                         let message = toastManager.toastMessage {

                          VStack {
                              ToastView(message: message)
                              Spacer()
                          }
                          .padding(.top, 10)
                          .transition(.move(edge: .top).combined(with: .opacity))
                      }
                  }
                  .animation(.easeInOut(duration: 0.6), value: toastManager.showToast)
              }
    }
}
