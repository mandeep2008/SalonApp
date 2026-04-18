//
//  Onboarding.swift
//  SalonProject
//
//  Created by Prabh on 11/02/26.
//

import SwiftUI

struct Onboarding:View{
    @State private var tfName: String = ""
    
    var body:some View{
        VStack(spacing: 16){
            Text("What should we call you?")
            AppTextField(title:"",placeholder: "Enter your name", text: $tfName)
           
            AppButton(title: "Save", action: {})
        }.padding(.horizontal,24)
    }
    
}

//#Preview{
//    Onboarding()
//}
