//
//  ConfirmationView.swift
//  SalonProject
//
//  Created by Prabh on 15/02/26.
//
import SwiftUI

struct ConfirmationView: View {
    var body: some View {
        
        ZStack{
            Color.appBG
                .ignoresSafeArea()
            ScrollView(showsIndicators: false){
                VStack{
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 140))
                        .foregroundStyle(.appTheme)
                        .clipShape(Circle())
                        .shadow(
                            color: .appTheme.opacity(0.4),
                            radius: 10,
                            x: 0,
                            y: 6
                        )
                    
                    
                    
                    Text("You're All Set!")
                        .multilineTextAlignment(.leading)
                        .font(.appSemiBold(size: 34))
                        .foregroundStyle(.black)
                        .padding(.top)
                    Text("Your appointment has been confirmed. We've sent the details to your email and added it to your calendar.")
                        .foregroundStyle(.appTextGray).opacity(0.9)
                        .font(.appRegular(size: 18))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                    
                    VStack(spacing: 15){
                        HStack(spacing: 20){
                            Text("💇")
                                .frame(width: 30,height: 50)
                                .font(.system(size: 30))
                                .padding(.leading)
                                .padding(.trailing,8)
                                .background(.appBG)
                                .cornerRadius(10)
                            VStack{
                                Text("Signature Haircut")
                                    .foregroundStyle(.appTextGray)
                                    .font(.appSemiBold(size: 18))
                                Text("With Jessica Martinez")
                                    .foregroundStyle(.appTextGray)
                                    .font(.appRegular(size: 18))
                                
                            }
                            
                            Spacer()
                        }
                        HStack{
                            Text("📅")
                                .frame(width: 54,height: 50)
                                .font(.system(size: 30))
                            
                                .background(.appBG)
                                .cornerRadius(10)
                            
                            VStack{
                                Text("Tuesday, February 18")
                                    .foregroundStyle(.appTextGray)
                                    .font(.appSemiBold(size: 18))
                                Text("2:30 PM - 3:15 PM/÷")
                                    .foregroundStyle(.appTextGray)
                                    .font(.appRegular(size: 18))
                                
                            }
                            .padding(.leading)
                            Spacer()
                        }
                        HStack{
                            Text("📍")
                                .frame(width: 54,height: 50)
                                .font(.system(size: 40))
                            
                                .background(.appBG)
                                .cornerRadius(10)
                            
                            VStack{
                                Text("Downtown Location")
                                    .foregroundStyle(.appTextGray)
                                    .font(.appSemiBold(size: 18))
                                Text("123 Fashion Ave, Suite 200")
                                    .foregroundStyle(.appTextGray)
                                    .font(.appRegular(size: 18))
                                    .multilineTextAlignment(.center)
                                
                            }.padding(.leading)
                            Spacer()
                        }
                    }
                    .padding()
                    .padding()
                    .background(.white)
                    .cornerRadius(20)
                    .padding(.horizontal, 20)
                    .padding(.vertical)
                    
                    
                    AppButton(title: "ADD TO CALENDAR", action: {
                        
                    })
                    .padding(.top)
                    .padding(.horizontal)
                    
                    
                    Button(action: {}){
                        Text("View My Bookings")
                            .foregroundStyle(.appTextGray)
                            .font(.appBold(size: 18))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .overlay{
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.appTheme, lineWidth: 2)
                            }
                            
                        
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    
                    
                    
                    
                    
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    ConfirmationView()
}
