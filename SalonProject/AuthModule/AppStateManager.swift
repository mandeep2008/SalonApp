//
//  AuthManager.swift
//  SalonProject
//
//  Created by Prabh on 12/02/26.
//

import Foundation
import Combine

enum AppStates{
    //case onboarding
    case login
    case home
}



class AppStateManager: ObservableObject{
    @Published var currentAppState: AppStates = .home
    @Published var isLoggedIn: Bool = true
    @Published var hasCompletedOnboarding: Bool = false
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
//            observeAuth()
        }
    private func observeAuth(){
        AuthManager.shared.$session
            .receive(on: DispatchQueue.main)
            .sink{[weak self] session in
                guard let self = self else { return }
                let loggedIn = session != nil
                self.isLoggedIn = loggedIn
                
                if isLoggedIn{
                    currentAppState = .home
                }else{
                    currentAppState = .login
                }
            }.store(in: &cancellables)
    }
    func checkSession() {
            if isLoggedIn {
                    currentAppState = .home
            } else {
                currentAppState = .login
            }
        }
        
        func login() {
            isLoggedIn = true
            currentAppState = .home
        }
        
        func logout() {
            isLoggedIn = false
            hasCompletedOnboarding = false
            currentAppState = .login
        }
        
}

