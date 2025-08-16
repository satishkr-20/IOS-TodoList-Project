//
//  ItemModel.swift
//  TodoList Project
//
//  Created by Getepay 2022 on 09/03/25.
//

import Foundation

struct ItemModel: Identifiable , Codable {
    let title :String
    let isCompleted : Bool
    let id: String
    
    init(Id : String = UUID().uuidString, Title: String, IsCompleted: Bool) {
        self.id = Id
        self.title = Title
        self.isCompleted = IsCompleted
    }
    
    func updateCompleted() -> ItemModel {
        return ItemModel(Id: id, Title: title, IsCompleted: !isCompleted)
    }
}
