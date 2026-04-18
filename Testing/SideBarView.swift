//
//  SideBarView.swift
//  Testing
//
//  Created by Viv.io on 30/1/2026.
//

import SwiftUI
import PhotosUI
import SwiftData

struct SideBarView: View {
    
    @State private var date = Date()
    @State private var description: String = ""
    
    @Environment(\.modelContext) private var context
    @Query private var items: [DataItem]
    @State private var currentItem: DataItem?
    
    @State private var avatarImage: NSImage?
    @State private var PhotosPickerItem: PhotosPickerItem? //optional bc we only have it when they select it
    
    
    enum Categories: String, CaseIterable, Identifiable {
        case sport, music, social, gaming, exploring, cooking, arts, nature, other
        var id: Self { self }
    }
    @State private var selectedFlavor: Categories = .sport
    
    
    var body: some View {
        VStack {
            Text("Activity Details")
                .font(.largeTitle)
                .padding()
            //Pick a Date
            HStack {
                DatePicker(
                    "When did you do this?",
                    selection: $date
                )
                .padding(.horizontal, 30)
                Spacer()
            }
            //What did I do?
            Form {
                TextField(text: $description, prompt: Text("What did you do?")) {
                    Text("Description")
                }
                .padding(.horizontal, 30)
            }
            //Category
            List {
                Picker("Category", selection: $selectedFlavor) {
                    Text("Sport").tag(Categories.sport)
                    Text("Music").tag(Categories.music)
                    Text("Social").tag(Categories.social)
                    Text("Gaming").tag(Categories.gaming)
                    Text("Exploring").tag(Categories.exploring)
                    Text("Cooking").tag(Categories.cooking)
                    Text("Arts and Craft").tag(Categories.arts)
                    Text("Nature").tag(Categories.nature)
                    Text("Other").tag(Categories.other)
                }
            }
            .padding(.horizontal, 13.5)
            PhotosPicker(selection: $PhotosPickerItem, matching: .images) {
                Image(nsImage: avatarImage ?? NSImage(resource: .IMG_8070))
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 250, height: 250)
                    .clipShape(Rectangle())
            }
            .padding(13.5)
            .onChange(of: PhotosPickerItem) { _, _ in
                Task {
                        if let PhotosPickerItem = PhotosPickerItem {
                            if let data = try? await PhotosPickerItem.loadTransferable(type: Data.self) {
                                
                                avatarImage = NSImage(data: data)
                                
                            }
                        }
                    }
            }
            Text("Hi! This is a sidebar which will eventually be replaced by a functional form. For now, this is just what the UI should look like. Instead of editing photo dates and event details in the log tab, editing would be done on the side panel here.")
                .padding(13.5)
            Spacer(minLength: 200)
        }
        .navigationBarBackButtonHidden(true)
    }
    
    
}

