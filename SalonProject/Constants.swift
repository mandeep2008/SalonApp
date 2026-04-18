//
//  Constants.swift
//  SalonProject
//
//  Created by Prabh on 14/02/26.
//

import Foundation
import SwiftUI


extension Font{
    static func appRegular(size: CGFloat) -> Font {
        return .custom("Poppins-Regular", size: size)
    }
    
    static func appMedium(size: CGFloat) -> Font {
        return .custom("Poppins-Medium", size: size)
    }
    
    static func appSemiBold(size: CGFloat) -> Font {
        return .custom("Poppins-SemiBold", size: size)
    }
    
    
    static func appBold(size: CGFloat) -> Font {
        return .custom("Poppins-Bold", size: size)
    }
    
    static func appExtraBold(size: CGFloat) -> Font {
        return .custom("Poppins-ExtraBold", size: size)
    }
    
    static func appLight(size: CGFloat) -> Font {
        return .custom("Poppins-Light", size: size)
    }
    
    
}



func getGreetingText() -> String{
    let hour = Calendar.current.component(.hour, from: Date())
    
    switch hour{
    case 5..<12:
        return "Good Morning"
    case 12..<17:
        return "Good Afternoon"
    case 17..<21:
        return "Good Evening"
    default:
        return "Good Night"
    }
}
