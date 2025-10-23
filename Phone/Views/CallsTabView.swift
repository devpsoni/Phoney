//
//  CallsViewTab.swift
//  Phone
//
//  Created by Dev Soni on 20/10/25.
//

import SwiftUI

struct CallsTabView: View {
    var body: some View {
        
            // TOP BAR
            HStack {
                Menu {
                    Button("Set", systemImage: "phone.fill") {
                        
                    }
                    
                    Divider()
                    
                    Button("Add", systemImage: "person.crop.circle.fill.badge.plus") {
                        
                    }
                    
                    Divider()
                    
                    Button("Modify", systemImage: "pencil.circle.fill") {
                        
                    }
                    
                    Divider()
                    
                    Button("Scan", systemImage: "document.viewfinder.fill") {
                        
                    }
                    
                } label: {
                    Text("Edit")
                        .fontWeight(.medium)
                        .foregroundStyle(.black)
                        .padding(.horizontal, 2)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.glass)
                .buttonBorderShape(.roundedRectangle(radius: 30))
                
                Spacer()
                
                Text("Calls")
                    .bold()
                
                Spacer()
                
                Button{
                    
                } label: {
                    Image(systemName: "line.3.horizontal.decrease")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20)
                        .foregroundStyle(.black)
                        .padding(8)
                }
                .buttonStyle(.glass)
                .buttonBorderShape(.circle)
            }
            .padding(.horizontal)
            
            ScrollView {
                HStack {
                    Text("Recents")
                        .bold()
                        .font(.title3)
                    Spacer()
                }
                .padding()
                
            }
        
    }
}

#Preview {
    CallsTabView()
}
