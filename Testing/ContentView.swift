//
//  ContentView.swift
//  Testing
//
//  Created by Viv.io on 29/1/2026.
//


import SwiftUI
import SwiftData

struct ContentView: View {
    
    @State private var selectedDate: Date = Date()
    
    var body: some View {
        
        NavigationSplitView() {
            SideBarView()
        } detail: {
            ScheduleView { date in
                selectedDate = date
                print("Date selected: \(date)")
            }
            .modelContainer(for: DataItem.self)
            .navigationTitle("Digi-Log")
            .toolbarTitleDisplayMode(.inline)
        }
        
    }
    
}

#Preview {
    ContentView()
}
