//
//  NoListView.swift
//  TodoList Project
//
//  Created by Getepay 2022 on 09/03/25.
//

import SwiftUI


struct NoListView: View {
    @State var animate: Bool = false

    var body: some View {
        ScrollView {
            VStack (spacing: 20){
                Text("There is no Items !!").font(.title).fontWeight(.bold)
                
                Text("Be more productive and add some todos to finish then on time !!").padding(.bottom,20)
                
                NavigationLink(destination: AddView(), label: {
                    Text("Add something 😃").foregroundColor(.black).font(.headline).frame(height: 55).frame(maxWidth: .infinity).background(animate ? Color("NewColor") : Color.accentColor).cornerRadius(10)// ctrl+cmd+space for emoji
                }).padding(.horizontal,animate ? 30 : 50).shadow(color: animate ? Color("NewColor").opacity(0.7) : Color.accentColor.opacity(0.7) , radius: animate ? 30 : 50 ,x: 0,y: animate ? 50: 30).offset(y: animate ? -7 : 0)
                
                
            
                
            }.multilineTextAlignment(.center).padding(40).onAppear(perform: addAnimate)
        }.frame(maxWidth: .infinity,maxHeight: .infinity)
    }
    func addAnimate() {
        guard !animate else {return}
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(Animation.easeInOut(duration: 2.0).repeatForever()) {
                animate.toggle()
            }
        }
    }
}

#Preview {
    NoListView()
}
