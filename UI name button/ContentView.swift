//
//  ContentView.swift
//  InteractiveUIModelWithProperty
//

import SwiftUI

struct ContentView: View {
    
   @State private var name = ""
   @State private var textTitle = "What is your name?"
    
    var body: some View {
        
        VStack{
            
            Text(textTitle)
                .font(.title)
            TextField("Type Your Name Here...", text: $name)
                .font(.title)
                .multilineTextAlignment(.center)
                .border(Color.gray, width: 1)
            
                Button("Submit Name") {
                    print(name)
                    textTitle = "Welcome, \(name)!"
    
//                Text("Welcome, \(name)!")
//                    .font(.title)
                
            }//end welcome name
            //  No dollar sign is needed for name property here because we want the program to return the value the user entered rather than store it. In other words, the name property isn't changing here, therefore no binding needed.
                .font(.title2)
                .buttonStyle(.borderedProminent)
                .tint(.purple)
            
        }//end VStack
        .padding()
    }//end body
}//end struct


#Preview {
    ContentView()
}
