//
//  ScheduleView.swift
//  Testing
//
//  Created by Viv.io on 30/1/2026.
//

import SwiftUI
import SwiftData


struct ScheduleView: View {
    @State private var selectedSessionDate: Date = Date.now
    @State private var selectedSessionHour: Date = Date.now
    
    //Data
    @Environment(\.modelContext) private var context // context stores various methods to add delete and manipulate objects
    
    var onDateSelected: (Date) -> Void
    
    var body: some View {
        VStack(spacing: 10) {
            Spacer()
            CalendarView {selectedDate, selectedHour in
                self.selectedSessionDate = selectedDate
                self.selectedSessionHour = selectedHour
            }
            
            Spacer()
        }
    }
}
