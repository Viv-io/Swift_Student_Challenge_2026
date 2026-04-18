//
//  CalendarView.swift
//  Testing
//
//  Created by Viv.io on 30/1/2026.
//

import SwiftUI
import SwiftData
import PhotosUI

struct CalendarView: View {
    @State private var currentMonth = Date.now
    @State private var selectedDate = Date.now
    @State private var selectedHour = Date.now
    @State private var days: [Date] = []
    
    
    //popover
    @State private var showingPopover: Bool = false
    
    //data
    @Environment(\.modelContext) private var context
    @Query private var items: [DataItem] // retrieve all of the items from local data store into an array
    
    //photos
    @State private var avatarImage: NSImage?
    @State private var PhotosPickerItem: PhotosPickerItem?
    
    //calendar photos
    @State private var selectedPickerItem: PhotosPickerItem?
    @State private var dayBeingEdited: Date?
    @State private var showingPhotoPicker = false
    
    let daysOfWeek = Date.capitalizedFirstLettersOfWeekdays
    let columns = Array(repeating: GridItem(.flexible()), count: 7)
    
    var onDateSelected: (Date, Date) -> Void
    
    var body: some View {
        TabView {
            Tab("Calendar", systemImage: "tray.and.arrow.down.fill") {
                ScrollView {
                    VStack(spacing: 20) {
                        // Month navigation
                        HStack {
                            Text(currentMonth.formatted(.dateTime.year().month()))
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(.white)
                            Spacer()
                            Button {
                                currentMonth = Calendar.current.date(byAdding: .month, value: -1, to: currentMonth)!
                                updateDays()
                            } label: {
                                Image(systemName: "chevron.left")
                                    .font(.title2)
                                    .foregroundStyle(.blue)
                            }
                            Button {
                                currentMonth = Calendar.current.date(byAdding: .month, value: 1, to: currentMonth)!
                                updateDays()
                            } label: {
                                Image(systemName: "chevron.right")
                                    .font(.title2)
                                    .foregroundStyle(.blue)
                            }
                        }
                        
                        // Days of the week row
                        HStack {
                            ForEach(daysOfWeek.indices, id: \.self) { index in
                                Text(daysOfWeek[index])
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                            }
                        }
                        
                        // Grid of days
                        LazyVGrid(columns: columns, spacing: 10) { // spacing controls vertical gap between grids
                            ForEach(days, id: \.self) { day in
                                
                                Button {
                                    selectedDate = day.startOfDay
                                    //                            dayBeingEdited = selectedDate //*
                                    //                            selectedPickerItem = nil// reset picker*
                                    //                            showingPhotoPicker = true
                                    if let placeholder = NSImage(named: "26_Jackets_2") {// create a placeholder from assetsr
                                        
                                        addItem(date: selectedDate, image: placeholder)
                                    } else {
                                        print("image not found")
                                        addItem(date: selectedDate, image: nil)
                                    }
                                    if day >= Date.now.startOfDay && day.monthInt == currentMonth.monthInt {
                                        onDateSelected(selectedDate, selectedHour)
                                        showingPopover = true
                                    }
                                } label: {
                                    VStack {
                                        Text(day.formatted(.dateTime.day()))
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundStyle(foregroundStyle(for: day))
                                            .frame(maxWidth: .infinity, minHeight: 25)
                                            .background(
                                                Circle()
                                                    .foregroundStyle(
                                                        day.formattedDate == selectedDate.formattedDate
                                                        ? .blue
                                                        : .clear
                                                    )
                                            )
                                        
                                        if let image = imageForDay(day) {
                                            Image(nsImage: image)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(height: 80)
                                                .frame(maxWidth: 100)
                                                .clipped()
                                                .border(Color.white, width: 3)
                                        } else {
                                            Image(systemName: "photo")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 80)
                                                .foregroundStyle(.white.opacity(0.3))
                                        }
                                        
                                        //bad tedious things end
                                        
                                        Spacer()
                                    }
                                    
                                }
                                
                            }
                            
                        }
                        
                        
                        
                    }
                    .padding()
                    .onAppear {
                        updateDays()
                        onDateSelected(selectedDate, selectedHour)
                    }
                    
                }
                
            }
            Tab("Log", systemImage: "tray.and.arrow.up.fill") {
                List {
                    ForEach (items) { item in
                        ItemRowView(item: item)
                        
                    }
                    .onDelete { indexes in
                        for index in indexes {
                            deleteItem(items[index])
                        }
                        
                    }
                }
            }
            Tab("WidgetView", systemImage: "tray.and.arrow.up.fill") {
                WidgetView()
            }
        }
        
        
    }
    //display image on calendar
    func imageForDay(_ day: Date) -> NSImage? {
        let normalizedDay = day.startOfDay
        
        if let item = items.first(where: { $0.date.startOfDay == normalizedDay }),
           let data = item.imageData,
           let image = NSImage(data: data) {
            return image
        }
        
        return nil
    }
    
    //data
    func addItem(date: Date, image: NSImage?) {
        //create the item
        let normalizedDate = date.startOfDay
        
        // Check if item already exists for this date
        if items.contains(where: { $0.date.startOfDay == normalizedDate }) {
            print("Item already exists for this date")
            return
        }
        
        let data = image.flatMap { nsImageToData($0) }
        let item = DataItem(name: "Test Item", date: normalizedDate, imageData: data)//*
        print("Inserting date:", date)
        //add the item to the data context
        context.insert(item)
        try? context.save()
        
    }
    
    func deleteItem(_ item: DataItem) {
        context.delete(item)
    }
    
    func updateItem(_ item: DataItem) {
        //edit the item data
        item.name = "Updated Item"
        //save the context
        try? context.save()
    }
    
    func nsImageToData(_ image: NSImage) -> Data? {
        guard
            let tiffData = image.tiffRepresentation,
            let bitmap = NSBitmapImageRep(data: tiffData)
        else { return nil }
        
        return bitmap.representation(using: .jpeg, properties: [:])
    }
    
    private func updateDays() {
        days = currentMonth.calendarDisplayDays
    }
    
    private func foregroundStyle(for day: Date) -> Color {
        let isDifferentMonth = day.monthInt != currentMonth.monthInt
        let isSelectedDate = day.formattedDate == selectedDate.formattedDate
        let isPastDate = day < Date.now.startOfDay
        
        if isDifferentMonth {
            return isSelectedDate ? .black : .white.opacity(0.3)
        } else if isPastDate {
            return .white.opacity(0.3)
        } else {
            return isSelectedDate ? .black : .white
        }
    }
}

import Foundation

extension Date {
    static var firstDayOfWeek = Calendar.current.firstWeekday
    
    static var capitalizedFirstLettersOfWeekdays: [String] {
        let calendar = Calendar.current
        // Adjusted for the different weekday starts
        var weekdays = calendar.shortWeekdaySymbols
        if firstDayOfWeek > 1 {
            for _ in 1..<firstDayOfWeek {
                if let first = weekdays.first {
                    weekdays.append(first)
                    weekdays.removeFirst()
                }
            }
        }
        return weekdays.map { $0.capitalized }
    }
    
    var startOfMonth: Date {
        Calendar.current.dateInterval(of: .month, for: self)!.start
    }
    
    var endOfMonth: Date {
        let lastDay = Calendar.current.dateInterval(of: .month, for: self)!.end
        return Calendar.current.date(byAdding: .day, value: -1, to: lastDay)!
    }
    
    var numberOfDaysInMonth: Int {
        Calendar.current.component(.day, from: endOfMonth)
    }
    
    var firstWeekDayBeforeStart: Date {
        let startOfMonthWeekday = Calendar.current.component(.weekday, from: startOfMonth)
        var numberFromPreviousMonth = startOfMonthWeekday - Self.firstDayOfWeek
        if numberFromPreviousMonth < 0 {
            numberFromPreviousMonth += 7 // Adjust to a 0-6 range if negative
        }
        return Calendar.current.date(byAdding: .day, value: -numberFromPreviousMonth, to: startOfMonth)!
    }
    
    var calendarDisplayDays: [Date] {
        var days: [Date] = []
        // Start with days from the previous month to fill the grid
        let firstDisplayDay = firstWeekDayBeforeStart
        var day = firstDisplayDay
        while day < startOfMonth {
            days.append(day)
            day = Calendar.current.date(byAdding: .day, value: 1, to: day)!
        }
        // Add days of the current month
        for dayOffset in 0..<numberOfDaysInMonth {
            if let newDay = Calendar.current.date(byAdding: .day, value: dayOffset, to: startOfMonth) {
                days.append(newDay)
            }
        }
        return days
    }
    
    var monthInt: Int {
        Calendar.current.component(.month, from: self)
    }
    
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }
    
    var hourInt: Int {
        Calendar.current.component(.hour, from: self)
    }
    
    var minuteInt: Int {
        Calendar.current.component(.minute, from: self)
    }
    
    var formattedDate: String {
        let formatter = ISO8601DateFormatter()
        formatter.timeZone = .current
        formatter.formatOptions = [.withFullDate]
        return formatter.string(from: self)
    }
    
    var formattedDateHourCombined: String {
        let formatter = ISO8601DateFormatter()
        formatter.timeZone = .current
        return formatter.string(from: self)
    }
}
