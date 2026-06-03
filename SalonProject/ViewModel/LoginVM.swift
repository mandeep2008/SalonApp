import Foundation
import Combine
import Alamofire

@MainActor
class LoginVM: ObservableObject {
    
    func isValidLogin(phoneNumber: String) -> Bool{
        if phoneNumber.isEmpty {
            ToastManager.shared.show(message: "Please enter your phone number.")
            return false
        }else{
            return true
        }
    }
    
   
    
    func login(phoneNumber: String, completion: @escaping() -> Void) {
        Task{
            let data = await AuthManager.shared.sendOtp(phone: phoneNumber)
            
            if let success = data["success"] as? Bool, success{
                print("OTP Sent Successfully")

                completion()
            }else{
                let error = data["error"] as? String ?? "Unknown Error"

                       print(error)
            }
            
        }
//        let param = ["phone_number": phoneNumber]
        
//        NetworkManager.shared.request(endpoint: "auth/send-otp", method: .post,parameters: param){ (result: Result<LoginResponse, AFError>) in
//            switch result {
//                               
//                           case .success(let response):
//                
//                               print("✅ Success:", response)
//                               completion()
//                               
//                               
//                           case .failure(let error):
//                               print("❌ Failed:", error)
//                               
//                           }
//        }
        
    }
}




