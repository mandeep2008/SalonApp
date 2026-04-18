//
//  ServicesTabView.swift
//  SalonProject
//
//  Created by Prabh on 15/02/26.
//

import SwiftUI

struct ServicesTabView: View {
    
    var serviceTypesList = ["All", "Hair","Nails","Facial","Massage"]
    @State private var selectedId = 0
    @State var moveTo_serviceDetail = false
    var body: some View {
        ZStack{
            Color.appBG
                .ignoresSafeArea()
            VStack(spacing: 0){
                Text("Our Services")
                    .font(.appSemiBold(size: 34))
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ScrollView(.horizontal,showsIndicators: false){
                    LazyHStack{
                        
                        ForEach(serviceTypesList.indices, id: \.self){ i in
                            Text(serviceTypesList[i])
                                .foregroundStyle(selectedId == i ? .white : .appTextGray)
                                .font(.appMedium(size: 16))
                                .padding(.vertical)
                                .padding(.horizontal, 28)
                                .overlay{
                                    RoundedRectangle(cornerRadius: 30).stroke(Color.appTheme.opacity(0.4), lineWidth: 1)
                                }
                                .background(selectedId == i ? .appTheme : .white)
                                .cornerRadius(30)
                                .onTapGesture {
                                    selectedId = i
                                }
                        }
                    }
                }
                .frame(height: 80)
                ScrollView(showsIndicators: false){
                    LazyVStack(spacing: 20){
                        
                        ForEach(servicesList) { service in
                            ServiceCardView(serviceCardData: service)
                                .onTapGesture {
                                    moveTo_serviceDetail = true
                                }
                        }
                    }
                    .padding(.bottom)
                }
               
                
                Spacer()
                
            }.padding(.horizontal, 20)
            
        }
        .navigationDestination(isPresented: $moveTo_serviceDetail, destination: {
            ServiceDetailView().navigationBarHidden(true)
        })
    }
}

#Preview {
    ServicesTabView()
}


struct OurService: Identifiable {
    let id = UUID()
    let title: String
    let duration: String
    let description: String
    let price: String
}

let servicesList: [OurService] = [
    
    OurService(
        title: "Signature Haircut",
        duration: "45 min",
        description: "Precision cut with consultation, wash, style, and finish",
        price: "$65"
    ),
    
    OurService(
        title: "Balayage Color",
        duration: "3 hours",
        description: "Hand-painted highlights for natural dimension and glow",
        price: "$220"
    ),
    
    OurService(
        title: "Gel Manicure",
        duration: "60 min",
        description: "Long-lasting gel polish with nail care and hand massage",
        price: "$55"
    ),
    
    OurService(
        title: "Hydrating Facial",
        duration: "75 min",
        description: "Deep cleansing facial with hydration treatment and glow boost",
        price: "$95"
    )
]


struct ServiceCardView: View {
    let serviceCardData: OurService
    var body: some View {
        VStack(alignment: .leading){
            Text(serviceCardData.title)
                .font(.appMedium(size: 26))
            
            HStack(spacing: 6) {
                Image(systemName: "clock")
                Text(serviceCardData.duration)
            }
            .font(.appMedium(size: 16))
            .foregroundStyle(.gray)
            
            Text(serviceCardData.description)
                .multilineTextAlignment(.leading)
                .font(.appMedium(size: 16))
                .foregroundStyle(.gray)
                .lineLimit(3)
            
            
            // Price
            HStack{
                Text(serviceCardData.price)
                    .font(.appBold(size: 32))
                    .foregroundStyle(.appTheme)
                Spacer()
                
                Button(action: {}){
                    Text("Book")
                        .font(.appBold(size: 16))
                        .foregroundStyle(.white)
                        .padding()
                        .padding(.horizontal)
                        .background(.appTheme)
                        .cornerRadius(30)
                }
            }
            
            
            
        }
        .padding()
        .background(.white)
        .cornerRadius(20)
    }
}


