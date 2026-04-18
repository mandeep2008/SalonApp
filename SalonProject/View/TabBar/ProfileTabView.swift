//
//  ProfileTabView.swift
//  SalonProject
//
//  Created by Prabh on 16/02/26.
//

import SwiftUI

struct ProfileTabView: View {
    
    let accountArr: [SettingModel] = [SettingModel(image: "📅", title: "My Appointments"),
                                      SettingModel(image: "💳", title: "Payment Methods"),
                                      SettingModel(image: "🎁", title: "Rewards & Offers")
    ]
    
    let preferncesArr: [SettingModel] = [SettingModel(image: "❤️", title: "Favorite Services"),
                                      SettingModel(image: "🔔", title: "Notifications")
    ]
    
    let supportArr: [SettingModel] = [SettingModel(image: "💬", title: "Contact Us"),
                                      SettingModel(image: "⭐", title: "Rate Our App")
    ]
    
    
    var body: some View {
        ZStack{
            Color.appBG.ignoresSafeArea()
            ScrollView(showsIndicators: false){
                VStack{
                    userDetail
                    pointsView
                    
                    accountList
                    
                    preferencesList
                        .padding(.top)
                    
                    supportList.padding(.top)
                }
                .padding(.vertical)
            }
        }
    }
    
    var userDetail: some View{
        VStack{
            Text("E")
                .font(.appMedium(size: 50))
                .foregroundStyle(.white)
                .frame(width: 120, height: 120)
                .background(LinearGradient(colors: [.appTheme, .appTheme.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                .cornerRadius(60)
                .overlay{
                    Circle().stroke(Color.white, lineWidth: 5)
                }
                .shadow(color: .black.opacity(0.1), radius: 10)
            
            Text("Emma Rodriguez")
                .foregroundStyle(.appTextGray)
                .font(.appMedium(size: 34))
            
            Text("emma.rodriguez@email.com")
                .foregroundStyle(.appTextGray)
                .font(.appMedium(size: 16))
               
            
            
            Text("✨ VIP Member")
                .font(.appMedium(size: 16))
                .foregroundStyle(.appTheme)
                .padding()
                .padding(.horizontal, 4)
                .overlay{
                    RoundedRectangle(cornerRadius: 30).stroke(Color.appTheme.opacity(0.6))
                }
                .background(.white)
                .cornerRadius(30)
            
            
            
            Spacer()
        }
    }
    
    var pointsView: some View{
        HStack(spacing: 14){
            VStack(spacing: 0){
                Text("24")
                    .foregroundStyle(.appTheme)
                    .font(.appBold(size: 30))
                
                Text("VISITS")
                    .foregroundStyle(.appTextGray)
                    .font(.appRegular(size: 12))
            }
            .frame(maxWidth: .infinity)
            .frame(height: 100)
            .overlay{
                RoundedRectangle(cornerRadius: 20).stroke(Color.appTheme.opacity(0.4))
            }
            .background(.white)
            .cornerRadius(20)
            
            VStack(spacing: 0){
                Text("450")
                    .foregroundStyle(.appTheme)
                    .font(.appBold(size: 30))
                
                Text("POINTS")
                    .foregroundStyle(.appTextGray)
                    .font(.appRegular(size: 12))
            }
            .frame(maxWidth: .infinity)
            .frame(height: 100)
            .overlay{
                RoundedRectangle(cornerRadius: 20).stroke(Color.appTheme.opacity(0.4))
            }
            .background(.white)
            .cornerRadius(20)
            
            VStack(spacing: 0){
                Text("$85")
                    .foregroundStyle(.appTheme)
                    .font(.appBold(size: 30))
                
                Text("REWARDS")
                    .foregroundStyle(.appTextGray)
                    .font(.appRegular(size: 12))
            }
            .frame(maxWidth: .infinity)
            .frame(height: 100)
            .overlay{
                RoundedRectangle(cornerRadius: 20).stroke(Color.appTheme.opacity(0.4))
            }
            .background(.white)
            .cornerRadius(20)
        }
        .padding(.horizontal)
        .padding()
    }
    
    
    var accountList: some View{
        VStack{
            Text("ACCOUNT")
                .foregroundStyle(.appTheme)
                .font(.appMedium(size: 20))
                .frame(maxWidth: .infinity, alignment: .leading)
            VStack(spacing: 14){
                ForEach(accountArr.indices , id: \.self){ i in
                    SettingRowView(image: accountArr[i].image ?? "", title: accountArr[i].title ?? "")
                }
            }
            
        }
        .padding(.horizontal, 30)
    }
    
    var preferencesList: some View{
        VStack{
            Text("PREFERENCES")
                .foregroundStyle(.appTheme)
                .font(.appMedium(size: 20))
                .frame(maxWidth: .infinity, alignment: .leading)
            VStack(spacing: 14){
                ForEach(preferncesArr.indices , id: \.self){ i in
                    SettingRowView(image: preferncesArr[i].image ?? "", title: preferncesArr[i].title ?? "")
                }
            }
            
        }
        .padding(.horizontal, 30)
    }
    
    var supportList: some View{
        VStack{
            Text("SUPPORT")
                .foregroundStyle(.appTheme)
                .font(.appMedium(size: 20))
                .frame(maxWidth: .infinity, alignment: .leading)
            VStack(spacing: 14){
                ForEach(supportArr.indices , id: \.self){ i in
                    SettingRowView(image: supportArr[i].image ?? "", title: supportArr[i].title ?? "")
                }
            }
            
        }
        .padding(.horizontal, 30)
    }

}

#Preview {
    ProfileTabView()
}


struct SettingRowView: View {
    let image: String
    let title: String
    var body: some View {
        HStack{
            Text(image)
                .frame(width: 54,height: 50)
                .font(.system(size: 30))
            
                .background(.appBG)
                .cornerRadius(10)
            
            Text(title)
                .foregroundStyle(.appTextGray)
                .font(.appSemiBold(size: 20))
            Spacer()
            
            Button(action:{}){
                Text("→")
                    .foregroundStyle(.black)
                    .font(.appMedium(size:30))
                
            }
        }
        .padding(.horizontal)
        .padding(.vertical)
        .overlay{
            RoundedRectangle(cornerRadius: 20).stroke(Color.appTheme.opacity(0.4))
        }
        .background(.white)
        .cornerRadius(20)
    }
}


struct SettingModel{
    var image: String?
    var title: String?
}
