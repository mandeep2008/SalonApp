//
//  GlobalToast.swift
//  SalonProject
//
//  Created by Prabh on 12/02/26.
//

import Foundation
import Combine
import SwiftUI

final class ToastManager: ObservableObject {
    
    static let shared = ToastManager()
    @Published var toastMessage : String?
    @Published var showToast: Bool = false
    
    private init() {}
    
    func show(message: String) {
        DispatchQueue.main.async {
            
            self.toastMessage = message
            withAnimation(.easeInOut(duration: 0.5)){
                self.showToast = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation(.easeInOut(duration: 0.5)) {
                    self.showToast = false
                }

                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    self.toastMessage = nil
                }
            }
        }
    }
}



struct ToastView: View {
    
    let message: String
    
    var body: some View {
        Text(message)
            .foregroundColor(.white)
            .padding()
            .background(.appTheme)
            .cornerRadius(12)
            .padding(.horizontal, 20)
            .transition(.move(edge: .top).combined(with: .opacity))
    }
}
