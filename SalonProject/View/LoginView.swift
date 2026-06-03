//
//  LoginView.swift
//  SalonProject
//
//  Created by Prabh on 10/02/26.
//

import SwiftUI
import iPhoneNumberField
import PhoneNumberKit

struct LoginView: View {
    @State private var tfPhone: String = ""
    @State var isEditing: Bool = false
    @StateObject private var loginVM = LoginVM()
    @EnvironmentObject var appState: AppStateManager
    @State private var navigateToOtp: Bool = false
    
    
    let phoneNumberKit = PhoneNumberKit()

    var body: some View {
        VStack{
                VStack{
                    Text("Login")
                        .font(.system(size: 32)).bold()
                        .foregroundStyle(Color.appTheme)
                        .padding(.top, 20)
                    
                    Text("Enter your Phone Number")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                        .font(.system(size: 20))
                        .foregroundStyle(Color.black).opacity(0.7)
                        .padding(.top, 50)
                    iPhoneNumberField("Phone Number", text: $tfPhone,isEditing: $isEditing)
                        .flagHidden(false)
                        .flagSelectable(true)
                        .font(UIFont(size: 24, weight: .medium, design: .rounded))
                        .clearButtonMode(.whileEditing)
                        .onClear{_ in isEditing.toggle()}
                        .background(Color.white)
                        .textFieldStyle(.plain)
                        .cornerRadius(10)
                        .padding(.horizontal)
                    Text("We will send you one time password on you entered mobile number for verification.")
                        .multilineTextAlignment(.center)
                        .padding()
                        .font(.system(size: 14))
                        .foregroundStyle(Color.gray)
                    
                    AppButton(title: "Continue"){
                       let isValid = loginVM.isValidLogin(phoneNumber: tfPhone)
                        if isValid{
                            do{
                                let phoneNumber = try phoneNumberKit.parse(tfPhone)
                                let e164 = phoneNumberKit.format(phoneNumber, toType: .e164)
                               
                                loginVM.login(phoneNumber: e164, completion: {
                                    navigateToOtp = true
                                })
                            }catch{
                                
                            }
                        }
                    }
                        .padding()
                    Spacer()
                       
                }
                .padding(.horizontal)
                .navigationDestination(isPresented: $navigateToOtp, destination: {
                    OTPView()
                })
            
        }
    }
}

//#Preview {
//    LoginView()
//}





