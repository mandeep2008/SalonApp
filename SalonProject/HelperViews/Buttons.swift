//
//  Buttons.swift
//  SalonProject
//
//  Created by Prabh on 10/02/26.
//

import SwiftUI

import SwiftUI

struct AppButton: View {
    let title: String
    var background: Color = .appTheme
    var foreground: Color = .white
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.appBold(size: 18))
                .frame(maxWidth: .infinity)
                .padding()
                .background(background)
                .foregroundColor(foreground)
                .cornerRadius(16)
        }
        
    }
}

