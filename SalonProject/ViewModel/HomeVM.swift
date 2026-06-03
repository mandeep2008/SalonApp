//
//  HomeVM.swift
//  SalonProject
//
//  Created by Prabh on 15/03/26.
//

import Foundation
import Combine
import Alamofire

@MainActor
class HomeVM: ObservableObject {
    
    var param:Dictionary<String, any Sendable> = Dictionary()
    func consumePopularServiceAi() async{
       

    NetworkManager.shared.request(endpoint: "auth/send-otp", method: .post,parameters: param){ (result: Result<LoginResponse, AFError>) in
            switch result {

                           case .success(let response):

                               print("✅ Success:", response)
//                               completion()


                           case .failure(let error):
                               print("❌ Failed:", error)

                           }
        }
        
    }
}
