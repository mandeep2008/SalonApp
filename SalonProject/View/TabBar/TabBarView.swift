//
//  TabBarView.swift
//  SalonProject
//
//  Created by Prabh on 14/02/26.
//

import SwiftUI

struct TabBarView: View {
    var body: some View {
        
        TabView{
            HomeTabView()
                .tabItem{
                    Image(systemName: "house")
                    Text("Home")
                       
                }
            
            ServicesTabView()
                .tabItem{
                    Image(systemName: "gear")
                    Text("Services")
                        
                }
            
            Color.blue
                .tabItem{
                    Image(systemName: "calendar")
                    Text("Bookings")
                       
                }
            
           ProfileTabView()
                .tabItem{
                    Image(systemName: "person")
                    Text("Profile")
                        
                }
            
        }
        .tint(.appTheme)
    }
}

#Preview {
    TabBarView()
}

