//
//  HomeTabView.swift
//  SalonProject
//
//  Created by Prabh on 14/02/26.
//

import SwiftUI

struct HomeTabView: View {
    var body: some View {
        ZStack{
            Color.appBG.ignoresSafeArea()
            ScrollView(showsIndicators: false){
                topView
                
                nextAppointMentView
                optionsView
                popularServiceGrid
                    .padding(.bottom)
                
            }
            .padding(.horizontal, 24)
        }
       
      
    }
    
    
    
    
    var topView: some View {
        VStack(alignment: .leading,spacing: 0){
            Text(getGreetingText())
                .font(.appMedium(size: 18))
                .foregroundStyle(.appTextGray).opacity(0.9)
                .frame(maxWidth: .infinity, alignment: .leading)
               
            
            Text("Welcome back, \nEmma")
                .multilineTextAlignment(.leading)
                .font(.appSemiBold(size: 34))
                .foregroundStyle(.black)
               
                .padding(.top,10)
            
                HStack(spacing: 4){
                    Image(systemName: "sparkles")
                        .font(.system(size: 20))
                        .foregroundColor(.yellow)

                    Text("450 Points")
                        .foregroundStyle(.white)
                        .font(.appBold(size: 16))
                        .padding(.trailing, 4)
                        
                }
                .padding(.all)
                .padding(.horizontal, 6)
                .background(LinearGradient(colors: [.appTheme, .appTheme.opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                .cornerRadius(30)
                .padding(.top, 4)
        }
    }
    
    var nextAppointMentView: some View{
        VStack(){
            Text("NEXT APPOINTMENT")
                .foregroundStyle(.appTheme)
                .font(.appSemiBold(size: 16))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 4)
            
            HStack{
                VStack(alignment: .leading){
                    Text("Hair Color & Style")
                        .font(.appSemiBold(size: 26))
                    
                    Text("with Jessica Martinez")
                    
                    Text("📍Downtown Location")
                    
                }
                Spacer()
                VStack(spacing: 0){
                    Text("18")
                        .foregroundStyle(.appTheme)
                        .font(.appBold(size: 28))
                    Text("FEB")
                        .foregroundStyle(.appTextGray)
                        .font(.appRegular(size: 14))
                    
                    Spacer()
                    
                }
                
                
            }
            .padding(.vertical, 2)
            
                
        }
        .padding()
        .padding(.horizontal)
        .frame(maxWidth: .infinity)
        
        .overlay{
            RoundedRectangle(cornerRadius: 20).stroke(Color.appTheme.opacity(0.4),lineWidth: 2)
        }
        .background(.white)
        .cornerRadius(20)
        .shadow(
            color: .black.opacity(0.08),
            radius: 10,
            x: 0,
            y: 6
        )
        .padding(.vertical)
    }
    
    var optionsView : some View{
        VStack(spacing: 20){
            HStack(spacing: 20){
                Button(action: {}, label: {
                    VStack(spacing: 10){
                        Image(systemName: "calendar")
                            .tint(.black)
                            .font(.system(size: 30))
                           
                        Text("Book Now")
                            .font(.appSemiBold(size: 16))
                            .foregroundStyle(.black)
                    } .padding(.vertical,20)
                        .frame(maxWidth: .infinity)
                        .overlay{
                            RoundedRectangle(cornerRadius: 10).stroke(Color.appTheme.opacity(0.4), lineWidth: 1)
                        }
                        .background(.white)
                        .cornerRadius(10)
                        .shadow(
                            color: .appTheme.opacity(0.08),
                            radius: 10,
                            x: 0,
                            y: 6
                        )

                    
                })
               
                Button(action: {}, label: {
                    VStack(spacing: 10){
                        Image(systemName: "calendar")
                            .tint(.black)
                            .font(.system(size: 30))
                           
                        Text("Rewards")
                            .font(.appSemiBold(size: 16))
                            .foregroundStyle(.black)
                    } .padding(.vertical,20)
                        .frame(maxWidth: .infinity)
                        .overlay{
                            RoundedRectangle(cornerRadius: 10).stroke(Color.appTheme.opacity(0.4), lineWidth: 1)
                        }
                        .background(.white)
                        .cornerRadius(10)
                        .shadow(
                            color: .appTheme.opacity(0.08),
                            radius: 10,
                            x: 0,
                            y: 6
                        )
                    
                    
                })
                
            }
            
            HStack(spacing: 20){
                Button(action: {}, label: {
                    VStack(spacing: 10){
                        Image(systemName: "calendar")
                            .tint(.black)
                            .font(.system(size: 30))
                           
                        Text("Membership")
                            .font(.appSemiBold(size: 16))
                            .foregroundStyle(.black)
                    } .padding(.vertical,20)
                        .frame(maxWidth: .infinity)
                        .overlay{
                            RoundedRectangle(cornerRadius: 10).stroke(Color.appTheme.opacity(0.4), lineWidth: 1)
                        }
                        .background(.white)
                        .cornerRadius(10)
                        .shadow(
                            color: .appTheme.opacity(0.08),
                            radius: 10,
                            x: 0,
                            y: 6
                        )

                    
                })
               
                Button(action: {}, label: {
                    VStack(spacing: 10){
                        Image(systemName: "calendar")
                            .tint(.black)
                            .font(.system(size: 30))
                           
                        Text("Shop")
                            .font(.appSemiBold(size: 16))
                            .foregroundStyle(.black)
                    } .padding(.vertical,20)
                        .frame(maxWidth: .infinity)
                        .overlay{
                            RoundedRectangle(cornerRadius: 10).stroke(Color.appTheme.opacity(0.4), lineWidth: 1)
                        }
                        .background(.white)
                        .cornerRadius(10)
                        .shadow(
                            color: .appTheme.opacity(0.08),
                            radius: 10,
                            x: 0,
                            y: 6
                        )
                    
                })
                
            }
        }
    }
    
    
    var popularServiceGrid: some View{
        VStack{
            HStack{
                Text("Popular Services")
                    .foregroundStyle(.black)
                    .font(.appSemiBold(size: 22))
                Spacer()
                
                Button(action: {}, label: {
                    Text("See All")
                        .foregroundStyle(.appTheme)
                        .font(.appMedium(size: 16))
                })
            }.padding(.vertical)
            ScrollView(.horizontal, showsIndicators: false){
            LazyHStack{
                ForEach(services) { service in
                    PopularServiceCardView(service: service)
                        }
                }
            }
        }
    }
    
   
    
}

#Preview {
    HomeTabView()
}


struct PopularServiceCardView: View {
    
    let service: Service
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            // Top Image Section
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.appBG)
                
                Image(systemName: service.imageName)
                    .font(.system(size: 40))
            }
            .frame(height: 120)
            
            // Title
            Text(service.title)
                .font(.appMedium(size: 18))
                .foregroundStyle(.appTextGray)
            
            // Duration
            HStack(spacing: 6) {
                Image(systemName: "clock")
                Text(service.duration)
            }
            .font(.appMedium(size: 16))
            .foregroundStyle(.gray)
            
            // Price
            Text(service.price)
                .font(.appBold(size: 32))
                .foregroundStyle(.appTheme)
        }
        .padding()
        .frame(width: 260)
       
        .overlay(
            RoundedRectangle(cornerRadius: 25)
                .stroke(Color.appTheme.opacity(0.4), lineWidth: 1)
        )
        .background(.white)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.05), radius: 12, x: 0, y: 8)
    }
}



let services: [Service] = [
    Service(title: "Signature Cut",
            duration: "45 min",
            price: "$65",
            imageName: "scissors"),
    
    Service(title: "Hair Coloring",
            duration: "90 min",
            price: "$120",
            imageName: "paintbrush"),
    
    Service(title: "Beard Trim",
            duration: "30 min",
            price: "$40",
            imageName: "scissors"),
    
    Service(title: "Hair Spa",
            duration: "60 min",
            price: "$85",
            imageName: "drop.fill")
]



struct Service: Identifiable {
    let id = UUID()
    let title: String
    let duration: String
    let price: String
    let imageName: String
}
