//
//  AuthManager.swift
//  SalonProject
//
//  Created by Prabh on 15/02/26.
//
import Combine
import Foundation
import Supabase

@MainActor
final class AuthManager:ObservableObject{
    static let shared = AuthManager()
    private let client = SupabaseManager.shared.client
    
    @Published var session:Session? = nil
    
    init() {
        Task{
            await restoreSession()
            listenToAuthChanges()
        }
    }
}

extension AuthManager{
    func restoreSession() async{
        do{
            let currentSession = try await client.auth.session
            self.session = currentSession  
        }catch{
            print("Restore session error:", error)
            self.session = nil
        }
    }
    
    func listenToAuthChanges() {
        Task {
            for await (event, session) in client.auth.authStateChanges {
                self.session = session
            }
        }
    }

}


extension AuthManager{
    func sendOtp(phone:String) async -> [String: Any]{
        do {
            try await self.client.auth.signInWithOTP(phone: "+919478953771")
            return ["success":true]
            
        }catch{
            print("ERROR WHILE SENDING OTP")
            print(error)
            return [
                "success":false,
                "error":error.localizedDescription
            ]
        }
    }
    
    func verifyOtp(phone:String,otp:String) async -> [String:Any]{
        do{
            try await self.client.auth.verifyOTP(phone: "919478953771", token: "772453", type: .sms)
   
            return ["success":true]
        }catch{
            print("ERROR WHILE VERIFYING OTP")
            print(error)
            print(error.localizedDescription)
            return [
                "success":false,
                "error":error.localizedDescription
            ]
        }
         
    }
    func logout() async {
        do {
            try await client.auth.signOut()
        } catch {
            print("Logout error:", error)
        }
    }

}
