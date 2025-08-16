//
//  ListRowView.swift
//  TodoList Project
//
//  Created by Getepay 2022 on 09/03/25.
//

import SwiftUI

struct ListRowView: View {
    let item: ItemModel
    var body: some View {
        HStack {
            Image (systemName: item.isCompleted ? "checkmark.circle" : "circle").foregroundColor(item.isCompleted ? .green : .red)
            Text(item.title)
            Spacer()
            
        }.font(.title2).padding(.vertical,8)
    }
}

#Preview {
    let item1 = ItemModel(Title: "Item1", IsCompleted: true)
    let item2 = ItemModel(Title: "Item2", IsCompleted: false)
    return Group {
        ListRowView(item: item1)
        ListRowView(item: item2)
        
    } //.previewLayout(.sizeThatFits)
}
