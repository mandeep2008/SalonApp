//
//  ServiceDataModel.swift
//  SalonProject
//
//  Created by Prabh on 15/03/26.
//

import Foundation



struct ServiceDataModel: Codable{
    var id: String?
    var name: String?
    var description: String?
    var duration: Int?
    var price: Float?
    var featured_image: String?
    var category: String?
    var booking_count: Int
}

