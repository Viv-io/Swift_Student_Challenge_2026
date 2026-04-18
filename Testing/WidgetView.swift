//
//  WidgetView.swift
//  Testing
//
//  Created by Viv.io on 23/2/2026.
//

import SwiftUI
import SwiftData
import PhotosUI

struct WidgetView: View {
    
    //Data
    @Environment(\.modelContext) private var context // context stores various methods to add delete and manipulate objects
    let rows = [
        GridItem(.fixed(60), spacing: 10),
        GridItem(.fixed(60), spacing: 10),
    ]
    
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 30)
                .frame(width: 1000, height: 750)
                .foregroundColor(.white.opacity(0.3))
            HStack {
                Grid(alignment: .bottom, horizontalSpacing: 10, verticalSpacing: 10) {
                    GridRow {
                        ForEach(0..<2) { _ in
                            VStack {
                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 200)
                                    .foregroundStyle(.white.opacity(0.3))
                                Text("Friend_Name, 17:00")
                            }
                        }
                    }
                    GridRow {
                        ForEach(0..<3) { _ in
                            VStack {
                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 200)
                                    .foregroundStyle(.white.opacity(0.3))
                                Text("Friend_Name, 17:00")
                            }
                        }
                    }
                    GridRow {
                        ForEach(0..<3) { _ in
                            VStack {
                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 200)
                                    .foregroundStyle(.white.opacity(0.3))
                                Text("Friend_Name, 17:00")
                            }
                        }
                    }
                }
                .padding(.trailing, 100)
            }
            Text(Date.now.formatted(date: .long, time: .omitted))
                .font(.system(size: 36))
                .padding(.leading, 500)
                .padding(.bottom, 410)
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                        Text(context.date, format: .dateTime.hour().minute().second())
                            .font(.system(size:60))
                            .monospacedDigit() 
                    }
            .padding(.leading, 500)
            .padding(.bottom, 500)
        }
    }
}

#Preview {
    WidgetView()
}

