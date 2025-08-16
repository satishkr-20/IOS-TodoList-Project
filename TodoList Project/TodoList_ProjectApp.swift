//
//  TodoList_ProjectApp.swift
//  TodoList Project
//
//  Created by Getepay 2022 on 09/03/25.
//

import SwiftUI

@main
struct TodoList_ProjectApp: App {
    
    @StateObject var listViewModel : ListViewModel = ListViewModel()
    
    
    var body: some Scene {
        WindowGroup {
            NavigationView {
//                NoListView()
                ListView()
            }.environmentObject(listViewModel)
//            ContentView()
        }
    }
}
