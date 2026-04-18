//
//  DataItem.swift
//  Testing
//
//  Created by Viv.io on 14/2/2026.
//
import Foundation
import SwiftData
import PhotosUI

@Model
class DataItem: Identifiable{
    
    var id: String
    var name: String
    var date: Date // start of date only
    
    //trying photos
    var imageData: Data?
    
    init(name: String, date: Date = Date(), imageData: Data? = nil) { // every time something is stored, let item = DataItem(name: "Graduation", date: xxx)
        
        self.id = UUID().uuidString // every item has a unique id
        self.name = name
        self.date = Calendar.current.startOfDay(for: date) // start of date only
        self.imageData = imageData
    }
    
}
