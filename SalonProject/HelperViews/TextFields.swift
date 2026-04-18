//
//  TextFields.swift
//  SalonProject
//
//  Created by Prabh on 10/02/26.
//

import SwiftUI


struct AppTextField: View {
    let title: String?
    let placeholder: String
    @Binding var text: String

   // var keyboardType: key = .default
    var isSecure: Bool = false
    var borderColor: Color = .gray
    var focusedBorderColor: Color = .blue

    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            //Title
            if let title{
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
      
            // Field
            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                       // .keyboardType(keyboardType)
                }
            }
            .focused($isFocused)
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(
                        isFocused ? focusedBorderColor : borderColor,
                        lineWidth: 1
                    )
            )
        }
    }
}
