//
//  OTPView.swift
//  SalonProject
//
//  Created by Prabh on 11/02/26.
//

import SwiftUI

struct OTPView: View {
    @State private var otpCode: String = ""

    var body: some View {
        VStack{
            Text("Verify OTP")
                .font(.system(size: 32)).bold()
                .foregroundStyle(Color.appTheme)
                .padding(.top, 20)
            OTPFieldView(otpCode: $otpCode)
                .padding(.top, 50)
                
            AppButton(title: "Verify", action: {
                Task{
                    let response =  await AuthManager.shared.verifyOtp(phone: "9478953771", otp: "772453")
                    
                    if let success = response["success"] as? Bool, success{
                        
                    }else{
                        
                    }
                }
            })
                .padding()
                .padding(.vertical)
               
            Spacer()
        }.padding(.horizontal)

    }
}

#Preview {
    OTPView()
}


struct OTPFieldView: View {
    
    @Binding var otpCode: String
    @State private var otp: [String] = Array(repeating: "", count: 6)
    @FocusState private var focusedIndex: Int?
    
    var body: some View {
        HStack(spacing: 12) {
            ForEach(0..<6, id: \.self) { index in
                TextField("", text: $otp[index])
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.center)
                    .frame(width: 45, height: 55)
                    .tint(.appTheme)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(focusedIndex == index ? .appTheme : Color.gray, lineWidth: 2)
                    )
                    .focused($focusedIndex, equals: index)
                    .onChange(of: otp[index]) { newValue in
                        handleInput(newValue, at: index)
                        otpCode = otp.joined()
                    }
            }
        }
        .onAppear {
            focusedIndex = 0
        }
    }
    
    private func handleInput(_ value: String, at index: Int) {
        if value.count > 1 {
            otp[index] = String(value.prefix(1))
        }
        
        if !value.isEmpty {
            if index < 5 {
                focusedIndex = index + 1
            } else {
                focusedIndex = nil
            }
        }
        
        if value.isEmpty {
            if index > 0 {
                focusedIndex = index - 1
            }
        }
    }
}
