//
//  KeypadButton.swift
//  Phone
//
//  Created by Dev Soni on 23/10/25.
//

import SwiftUI

struct KeypadButton: View {
    
    var num: String
    var text: String
    var callButton: Bool = false
    
    var body: some View {
        if callButton {
            Button {
                
            } label: {
                Image(systemName: "phone.fill")
                    .font(.largeTitle)
            }
            .buttonStyle(KeypadPressedStyle(callButton: true))
        } else {
            Button {
                
            } label: {
                VStack (spacing: -6) {
                    Text(num)
                        .font(.largeTitle)
                    Text(text)
                        .font(.caption2)
                        .bold()
                }
            }
            .buttonStyle(KeypadPressedStyle())
        }
    }
    
    struct KeypadPressedStyle: ButtonStyle {
        var callButton: Bool = false
        func makeBody(configuration: Configuration) -> some View {
            ZStack {
                Circle()
                    .foregroundColor(
                        callButton ? (Color.green) : (configuration.isPressed ? Color(.systemGray3) : Color(.systemGray5)))
                    .frame(width: 80)
                
                configuration.label
                    .foregroundStyle(callButton ? .white : .black)
            }
            .clipShape(Circle())
        }
    }
}

#Preview {
    KeypadButton(num: "2", text: "A B C", callButton: true)
}
