//
//  LoginModel.swift
//  SalonProject
//
//  Created by Prabh on 12/02/26.
//

import Foundation

struct LoginResponse: Codable {
    let success: Bool?
}

struct VerifyOTPModel: Codable{
    var user: UserDataModel?
    var session: SessionDataModel?
}

struct UserDataModel: Codable{
    var id: String?
    var created_at: String?
    var name: String?
    var phone: String?
    var onboarded: Bool?
}

struct SessionDataModel: Codable{
    var access_token: String?
    var token_type: String?
    var expires_in: Int?
    var expires_at: Int?
    var refresh_token: String?
}




