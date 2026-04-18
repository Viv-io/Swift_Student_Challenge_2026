//
//  ItemRowView.swift
//  Testing
//
//  Created by Viv.io on 16/2/2026.
//
import SwiftUI
import PhotosUI
import SwiftData

struct ItemRowView: View {
    @Bindable var item: DataItem
    @Environment(\.modelContext) private var context
    
    @State private var selectedPhoto: PhotosPickerItem?

    var body: some View {
        HStack {
            Text(item.date, format: .dateTime.year().month().day())

            PhotosPicker(selection: $selectedPhoto, matching: .images) {
                if let data = item.imageData,
                   let nsImage = NSImage(data: data) {
                    Image(nsImage: nsImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                } else {
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                }
            }
            .onChange(of: selectedPhoto) { _, newValue in
                Task {
                    if let newValue,
                       let data = try? await newValue.loadTransferable(type: Data.self) {
                        item.imageData = data
                        try? context.save()
                    }
                }
            }
        }
    }
}
