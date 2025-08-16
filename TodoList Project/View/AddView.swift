//
//  AddView.swift
//  TodoList Project
//
//  Created by Getepay 2022 on 09/03/25.
//

import SwiftUI

struct AddView: View {
    
    // dismiss a view
    @Environment(\.presentationMode) var presentationMode
    
    @EnvironmentObject var listviewmodel : ListViewModel
    
    @State var textfieldText : String = ""
    @State var alertTitle : String = ""
    @State var showAlert : Bool = false
    
    
    var body: some View {
        ScrollView {
            VStack {
                TextField ("Type something here.....", text: $textfieldText).padding(.horizontal).frame(height: 55).background(Color(hue: 0.621, saturation: 0.048, brightness: 0.916)).cornerRadius(10)
                
                Button (action: saveButtonTapped, label: {
                    Text("Save").foregroundColor(.white).font(.headline).frame(height: 55).frame(maxWidth: .infinity).background(Color.accentColor)
                })
            }.padding(16)
            
        }.navigationTitle("Add an Item").alert(isPresented: $showAlert, content: getAlert)
    }
    
    func saveButtonTapped () {
        if textIsValid() {
            listviewmodel.addItem(title: textfieldText)
            presentationMode.wrappedValue.dismiss()
        }
        print("hello")
    }
    func textIsValid () -> Bool {
          if textfieldText.count < 3 {
            alertTitle = "Your todo item should contain atleast 3 characters 😟"
              showAlert.toggle()
              return false
        }
        return true
    }
    
    
    func getAlert () -> Alert {
        return Alert(title: Text(alertTitle))
    }
    
}

#Preview {
    NavigationView {
        AddView()
    }
//    AddView()
}
