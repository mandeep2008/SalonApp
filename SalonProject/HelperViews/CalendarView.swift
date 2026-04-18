//
//  CalendarView.swift
//  SalonProject
//
//  Created by Prabh on 17/02/26.
//

import Foundation
import SwiftUI
import FSCalendar

struct FSCalendarView: UIViewRepresentable {
    
    @Binding var selectedDate: Date
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIView(context: Context) -> FSCalendar {
        let calendar = FSCalendar()
        calendar.delegate = context.coordinator
        calendar.dataSource = context.coordinator
        calendar.scope = .month
        calendar.appearance.selectionColor = .appTheme
        calendar.appearance.todayColor = .appTheme.withAlphaComponent(0.6)
        calendar.scrollDirection = .horizontal
        calendar.appearance.headerTitleColor = .appTheme
        calendar.appearance.weekdayTextColor = .appTheme

        
        return calendar
    }
    
    func updateUIView(_ uiView: FSCalendar, context: Context) {
        uiView.select(selectedDate)
    }
    
    class Coordinator: NSObject, FSCalendarDelegate, FSCalendarDataSource {
        
        var parent: FSCalendarView
        
        init(_ parent: FSCalendarView) {
            self.parent = parent
        }
        
        func calendar(_ calendar: FSCalendar, didSelect date: Date, at monthPosition: FSCalendarMonthPosition) {
            parent.selectedDate = date
        }
    }
}

