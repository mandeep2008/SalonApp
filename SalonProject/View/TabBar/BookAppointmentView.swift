//
//  BookAppointmentView.swift
//  SalonProject
//
//  Created by Prabh on 17/02/26.
//

import SwiftUI

struct BookAppointmentView: View {
    @State private var selectedDate = Date()
    var body: some View {
        ZStack{
            Color.appBG.ignoresSafeArea()
            VStack{
                topView
                ScrollView(showsIndicators: false){
                    
                    stepsView
                    calendarView
                    timeGridView
                    stylistView
                    
                    appointmentDetailCarView
                    
                    AppButton(title: "CONFIRM BOOKING", action: {})
                        .padding()
                   
                    
                    
                }
            }
            .padding(.horizontal, 24)
        }
    }
    
    var topView: some View {
        HStack{
            
            Button(action:{}){
                Image(systemName: "arrow.left")
                    .foregroundStyle(.black)
                    .font(.system(size: 20))
                    .frame(width: 40, height: 40)
                    .background(.white)
                    .clipShape(Circle())
                    .overlay{
                        Circle().stroke(Color.black.opacity(0.1),lineWidth: 1)
                    }
                    
            }
            
            Text("Book Appointment")
                .multilineTextAlignment(.leading)
                .font(.appSemiBold(size: 30))
                .foregroundStyle(.black)
               
               
            Spacer()
            
                
        }
    }
    
    var stepsView: some View{
        HStack{
            Text("1")
                .frame(width: 45, height:  45)
                .font(.appSemiBold(size: 18))
                .foregroundStyle(.white)
                .background(.black)
                .clipShape(Circle())
            
            
            Rectangle().fill(.appTheme).opacity(0.8).frame(width: 50, height: 4)
            
            Text("2")
                .frame(width: 45, height:  45)
                .font(.appSemiBold(size: 18))
                .foregroundStyle(.white)
                .background(.appTheme).opacity(0.8)
                .clipShape(Circle())
            
            
            Rectangle().fill(.gray.opacity(0.3)).frame(width: 50, height: 4)
            Text("3")
                .frame(width: 45, height:  45)
                .font(.appSemiBold(size: 18))
                .foregroundStyle(.black)
                .background(.gray.opacity(0.3))
                .clipShape(Circle())
            
            
        }
    }
    
    var calendarView: some View{
        VStack{
            Text("SELECT DATE").font(.appMedium(size: 16))
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.appTheme)
                .padding(.top, 20)
                .padding(.horizontal)
            FSCalendarView(selectedDate: $selectedDate)
                .frame(height: 350)
                .padding(20)
                .background(.white)
                .cornerRadius(20)
        }
    }
    var timeGridView: some View{
        VStack{
            Text("CHOOSE TIME").font(.appMedium(size: 16))
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.appTheme)
                .padding(.top, 20)
                .padding(.horizontal)
            
            TimeSlotGridView()
            
            
        }
    }
    
    var stylistView: some View{
        VStack{
            Text("SELECT STYLIST").font(.appMedium(size: 16))
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.appTheme)
                .padding(.top, 20)
                .padding(.horizontal)
            
            
            StylistHorizontalGridView()
            
        }
    }
    
    
    var appointmentDetailCarView: some View{
        VStack(spacing: 10){
            HStack{
                Text("Service")
                    Spacer()
            
                Text("Signature Haircut")
                        .foregroundStyle(.appTextGray)
                        .font(.appSemiBold(size: 18))
                   
              
            }
            HStack{
                
                    Text("Date & Time")
                        .foregroundStyle(.appTextGray)
                        .font(.appSemiBold(size: 18))
                Spacer()
                    Text("Feb 18, 2:30 PM")
                        .foregroundStyle(.appTextGray)
                        .font(.appRegular(size: 18))
                    
                
            }
            HStack{
               
                    Text("Stylist")
                        .foregroundStyle(.appTextGray)
                        .font(.appSemiBold(size: 18))
                Spacer()
                    Text("Jessica Martinez")
                        .foregroundStyle(.appTextGray)
                        .font(.appRegular(size: 18))
                        .multilineTextAlignment(.center)
                    
                
            }
            
            HStack{
               
                    Text("Duration")
                        .foregroundStyle(.appTextGray)
                        .font(.appSemiBold(size: 18))
                Spacer()
                    Text("45 minutes")
                        .foregroundStyle(.appTextGray)
                        .font(.appRegular(size: 18))
                        .multilineTextAlignment(.center)
                    
                
            }
            Divider().frame(height: 2)
                .background(.gray).opacity(0.2)
                .padding(.vertical)
            HStack{
                Text("Total").font(.appBold(size: 22)).foregroundStyle(.appTextGray)
                Spacer()
                Text("$65").font(.appBold(size: 22)).foregroundStyle(.appTheme)
            }
            
        }
        .padding()
        //.padding(.vertical)
        .padding( 8)
        .background(.white)
        .cornerRadius(20)
        .padding(.horizontal, 10)
        .padding(.vertical)

    }

}

#Preview {
    BookAppointmentView()
}


import SwiftUI

struct TimeSlotGridView: View {
    
    let timeSlots = [
        "9:00 AM", "10:00 AM", "11:30 AM",
        "1:00 PM", "2:30 PM", "4:00 PM",
        "5:30 PM", "7:00 PM"
    ]
    
    @State private var selectedTime: String? = "2:30 PM"
    
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(timeSlots, id: \.self) { time in
                    Button {
                        selectedTime = time
                    } label: {
                        
                            Text(time)
                                .font(.appMedium(size: 16))
                                .frame(maxWidth: .infinity)
                                .frame(height: 40)
                                .background(backgroundColor(for: time))
                                .foregroundColor(textColor(for: time))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(borderColor(for: time), lineWidth: 1)
                                )
                                .cornerRadius(10)
                           
                    }
                }
            }
            .padding()

    }
    
    // MARK: - Styling Logic
    
    func backgroundColor(for time: String) -> Color {
        if selectedTime == time {
            return Color.appTheme
        } else {
            return Color.white
        }
    }
    
    func textColor(for time: String) -> Color {
        if selectedTime == time {
            return .white
        }
         else{
             return Color.appTextGray
        }
    }
    
    func borderColor(for time: String) -> Color {
        if selectedTime == time {
            return .clear
        } else {
            return Color.gray.opacity(0.4)
        }
    }
}



import SwiftUI

struct Stylist: Identifiable {
    let id = UUID()
    let name: String
    let role: String?
    let emoji: String
}

struct StylistHorizontalGridView: View {
    
    let stylists: [Stylist] = [
        Stylist(name: "Any Available", role: nil, emoji: "👩🏼"),
        Stylist(name: "Jessica M.", role: "Senior Stylist", emoji: "👩🏻"),
        Stylist(name: "Olivia R.", role: "Color Specialist", emoji: "👩🏽")
    ]
    
    @State private var selectedStylist: UUID?
    
    let rows = [
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHGrid(rows: rows, spacing: 30) {
                ForEach(stylists) { stylist in
                    VStack(spacing: 12) {
                        
                        // Avatar Circle
                        ZStack {
                            Circle()
                                .fill(Color(.systemGray6))
                                .frame(width: 110, height: 110)
                            
                            Text(stylist.emoji)
                                .font(.system(size: 50))
                        }
                        .overlay(
                            Circle()
                                .stroke(
                                    selectedStylist == stylist.id ?
                                    Color.appTheme :
                                    Color.clear,
                                    lineWidth: 4
                                )
                        )
                        
                        // Name
                        Text(stylist.name)
                            .font(.system(size: 18, weight: .semibold))
                        
                        // Subtitle
                        if let role = stylist.role {
                            Text(role)
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .onTapGesture {
                        selectedStylist = stylist.id
                    }
                }
            }
            .padding()
        }
    }
}
