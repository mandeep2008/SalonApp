//
//  NetworkManager.swift
//  SalonProject
//
//  Created by Prabh on 11/02/26.
//


import Foundation
import Alamofire

final class NetworkManager {
    
    static let shared = NetworkManager()
    private init() {}
    
    // Base URL
    private let baseURL = "https://salon-backend-fg66.onrender.com/"
    
    // Common Headers
    private var defaultHeaders: HTTPHeaders {
        [
            "Content-Type": "application/json",
            "Accept": "application/json"
        ]
    }
}

extension NetworkManager {
    
    func request<T: Decodable>(
        endpoint: String,
        method: HTTPMethod,
        parameters: Parameters? = nil,
        headers: HTTPHeaders? = nil,
        completion: @escaping (Result<T, AFError>) -> Void
    ) {
        
        let url = baseURL + endpoint
        print("param...\(parameters)")
        print("url...\(url)")
        AF.request(
            url,
            method: method,
            parameters: parameters,
            encoding: JSONEncoding.default,
            headers: headers ?? defaultHeaders
        )
        .validate()
        .responseDecodable(of: T.self) { response in
            
            switch response.result {
            case .success(let data):
                completion(.success(data))
                
            case .failure(let error):
                print("❌ Error:", error)
                completion(.failure(error))
            }
        }
    }
}

