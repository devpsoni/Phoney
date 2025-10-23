//
//  KeypadTabView.swift
//  Phone
//
//  Created by Dev Soni on 20/10/25.
//

import SwiftUI

struct KeypadTabView: View {
    var body: some View {
        Grid {
            GridRow {
                ZStack {
                    Circle()
                        .frame(width: 80)
                        .foregroundColor(Color(white: 0.8, opacity: 0.6))
                    VStack (spacing: 1) {
                        Text("1")
                            .font(.largeTitle)
                        Text("A B C")
                            .font(.caption)
                    }
                }
            }
            
            GridRow {
                Button {
                    
                } label: {
                    ZStack {
                        Circle()
                            .frame(width: 80)
                            .foregroundColor(Color(.systemGray5))
                        VStack (spacing: 1) {
                            Text("2")
                                .font(.largeTitle)
                            Text("D E F")
                                .font(.caption)
                        }
                    }
                    .clipShape(Circle())
                }
                .buttonStyle(KeypadPressedStyle())
            }
        }
    }
}

struct KeypadPressedStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .overlay(configuration.isPressed ? Circle().stroke(Color.black, lineWidth: 2) : Circle().stroke(Color.red, lineWidth: 2))
    }
}

#Preview {
    KeypadTabView()
}
