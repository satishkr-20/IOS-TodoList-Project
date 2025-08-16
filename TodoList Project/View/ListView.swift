//
//  ListView.swift
//  TodoList Project
//
//  Created by Getepay 2022 on 09/03/25.
//

import SwiftUI

struct ListView: View {
    @EnvironmentObject var listviewmodel : ListViewModel

    
    var body: some View {
        ZStack {
            if listviewmodel.items.isEmpty {
                NoListView().transition(AnyTransition.opacity.animation(.easeIn))
            } else {
                List {
                    ForEach(listviewmodel.items) {
                        item in
                        ListRowView (item: item)
                            .onTapGesture {
                                withAnimation(.linear) {
                                    listviewmodel.update(item: item)
                                }
                            }
                    }.onDelete(perform: listviewmodel.deleteitem)
                        .onMove(perform: listviewmodel.moveItem)
                }
            }
        }.navigationTitle("Todo List 🖌️")
            .navigationBarItems(leading: EditButton(),trailing: NavigationLink ("Add",destination: AddView()))
    }
}

#Preview {
//    ListView()
    NavigationView {
        ListView()
    }.environmentObject(ListViewModel())
    
}
