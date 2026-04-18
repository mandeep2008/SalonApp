//
//  ServiceDetail.swift
//  SalonProject
//
//  Created by Prabh on 23/02/26.
//

import SwiftUI

struct ServiceDetailView:View{
    @Environment(\.dismiss) var dismiss
    var title:String = "Lorem ipsum dolar"
    var category:String = "HAIR CARE · TREATMENT"
    @State private var isSheetPresented = true
    var body: some View{
            ZStack{
//                Color.appTheme
//                    .ignoresSafeArea()
                ScrollView{
                    VStack{
                        ZStack{
                            Color.appTheme
                            VStack{
                                HStack{
                                    NavButton(btnImg: "chevron.left", btnHeight: 50, btnWidth: 50, btnImgColor: Color.white, btnFillColor: Color.white, btnStrokeColor: Color.white, action: {
                                        dismiss()
                                    })
                                    Spacer()
                                    NavButton(btnImg: "heart", btnHeight: 50, btnWidth: 50, btnImgColor: Color.white, btnFillColor: Color.white, btnStrokeColor: Color.white, action: {
                                        print("saved")
                                    })
                                            
                                }
                                .padding(.horizontal, 15)
                                Spacer()
                                HStack{
                                    Button(action: {
                                        
                                    }, label: {
                                        Label(title: {
                                            Text("HAIR SERVICES")
                                                .foregroundStyle(Color.white)
                                                .font(Font.appSemiBold(size: 14))
                                        }, icon: {
                                            Image(systemName: "scissors")
                                                .renderingMode(.template)
                                                .foregroundStyle(Color.white)
                                        })
                                    })
                                    .padding(.horizontal)
                                    .frame(height: 40)
                                    .background(Color.white.opacity(0.1))
                                    .cornerRadius(25)
                                    .overlay{
                                        RoundedRectangle(cornerRadius: 25)
                                            .fill(Color.clear)
                                            .stroke(Color.white.opacity(0.5), lineWidth: 2)
                                    }
                                    Spacer()
                                    Button(action: {
                                        
                                    }, label: {
                                        HStack(spacing: 15){
                                            Label(title: {
                                                Text("4.9")
                                                    .foregroundStyle(Color.white)
                                                    .font(Font.appSemiBold(size: 14))
                                            }, icon: {
                                                Image(systemName: "star.fill")
                                                    .renderingMode(.template)
                                                    .foregroundStyle(Color.white)
                                            })
                                            Text("128")
                                                .foregroundStyle(Color.white)
                                                .font(Font.appLight(size: 14))
                                        }
                                        
                                    })
                                    .padding(.horizontal)
                                    .frame(height: 40)
                                    .background(Color.white.opacity(0.1))
                                    .cornerRadius(25)
                                    .overlay{
                                        RoundedRectangle(cornerRadius: 25)
                                            .fill(Color.clear)
                                            .stroke(Color.white.opacity(0.5), lineWidth: 2)
                                    }
                                }
                                .padding(.horizontal, 15)
                                .padding(.bottom, 30)
                            }
                        }
                        .frame(height: 300)
                        ZStack{
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white)
                            DetailInformation()
                        }
                        .frame(maxHeight: .infinity, alignment: .bottom)
                        .padding(.top, -30)
                        .edgesIgnoringSafeArea(.bottom)
                    }
                }
              
            }
//            .sheet(isPresented: $isSheetPresented){
//                BottomSheetView()
//                    .presentationDetents([.medium,])
//                // Optional: Control the visibility of the drag indicator
//                .presentationDragIndicator(.automatic)
//            }
        
    }
}

struct BottomSheetView: View {
    var body: some View {
        VStack(alignment:.leading) {
            Capsule()
                .frame(width: 40,height: 8)
            Text("This is a Bottom Sheet")
                .font(.headline)
                .padding()
            Divider()
            Text("You can add any content here, such as lists, forms, or even more complex UI elements.")
                .padding()
            Spacer()
        }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

struct InfoCard: View {
    var icon: String
    var title: String
    var subtitle: String

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title2)

            Text(title)
                .bold()

            Text(subtitle)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(20)
    }
}

#Preview{
        ServiceDetailView()
}

struct NavButton: View {
    var btnImg: String
    var btnHeight: CGFloat
    var btnWidth: CGFloat
    var btnImgColor: Color
    var btnFillColor: Color
    var btnStrokeColor: Color
    var action: () -> Void
    var body: some View {
        Button(action: {
            action()
        }, label: {
            Image(systemName: btnImg)
                .renderingMode(.template)
                .foregroundStyle(btnImgColor)
        })
        .frame(width: btnWidth, height: btnHeight)
        .background(btnFillColor.opacity(0.1))
        .cornerRadius(25)
        .overlay{
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.clear)
                .stroke(btnStrokeColor.opacity(0.5), lineWidth: 2)
        }
    }
}

struct DetailInformation: View {
    var layout = [GridItem(.flexible())]
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                (
                    Text("Signature\n Haircut")
                        .font(Font.appBold(size: 24))
                        .foregroundStyle(Color.black) +
                    Text("\n Precision crafted for you")
                        .font(Font.appMedium(size: 14))
                        .foregroundStyle(Color.appTheme.opacity(0.7))
                )
                Spacer()
                (
                    Text("$65")
                    .font(Font.appBold(size: 28))
                  +
                  Text("\nper session")
                        .font(Font.appMedium(size: 18))
                )
                    .foregroundStyle(Color.appTheme.opacity(0.7))
            }
            ScrollView(.horizontal){
                LazyHGrid(rows: layout, content: {
                    HStack{
                        Text("⏱ 45 min")
                            .font(Font.appSemiBold(size: 18))
                            .padding()
                            .background(Color.appBG)
                            .cornerRadius(15)
                            .overlay(content: {
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(Color.clear)
                                    .stroke(Color.appTheme.opacity(0.3))
                            })
                        Text("🔁  Every 4–6 wks")
                            .font(Font.appSemiBold(size: 18))
                            .padding()
                            .background(Color.appBG)
                            .cornerRadius(15)
                            .overlay(content: {
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(Color.clear)
                                    .stroke(Color.appTheme.opacity(0.3))
                            })
                        Text("✦ +12 pts")
                            .font(Font.appSemiBold(size: 18))
                            .padding()
                            .background(Color.appBG)
                            .cornerRadius(15)
                            .overlay(content: {
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(Color.clear)
                                    .stroke(Color.appTheme.opacity(0.3))
                            })
                        Text("👥  1,240+ booked")
                            .font(Font.appSemiBold(size: 18))
                            .padding()
                            .background(Color.appBG)
                            .cornerRadius(15)
                            .overlay(content: {
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(Color.clear)
                                    .stroke(Color.appTheme.opacity(0.3))
                            })
                            
                    }
                })
                .frame(height: 80)
            }
           Rectangle()
                .fill(Color.appBG)
                .frame(height: 1)
            Text("About")
                .font(Font.appBold(size: 24))
                .foregroundStyle(Color.black)
            Text("Our Signature Haircut is a precision-crafted experience tailored to your unique face shape, lifestyle, and hair texture. Beginning with a thorough style consultation, we move into a relaxing aromatherapy shampoo and scalp massage before your stylist shapes, finishes, and styles your hair with professional-grade products. Every detail is considered — from the initial wash to the final blow-dry, ensuring you leave feeling completely transformed. Includes a complimentary 7-day style refresh guarantee.")
                .font(Font.appRegular(size: 18))
                .foregroundStyle(Color.black)
        }
        .padding(.horizontal, 15)
    }
}
