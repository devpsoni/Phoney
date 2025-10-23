//
//  ContentView.swift
//  Phone
//
//  Created by Dev Soni on 29/09/25.
//

import SwiftUI

struct ContentView: View {
    
    
    var body: some View {
        VStack {
            TabView {
                Tab("Calls", systemImage: "clock.fill") {
                    CallsTabView()
                }
                
                Tab("Contacts", systemImage: "person.crop.circle.fill") {
                    ContactsView()
                }
                
                Tab("Keypad", systemImage: "circle.grid.3x3.fill") {
                    KeypadTabView()
                }
                
                Tab("Add", systemImage: "magnifyingglass", role: .search){
                    
                }
            }
        }
    }
}


#Preview {
    ContentView()
}
