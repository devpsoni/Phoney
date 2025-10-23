//
//  KeypadTabView.swift
//  Phone
//
//  Created by Dev Soni on 20/10/25.
//

import SwiftUI

struct KeypadTabView: View {
    var body: some View {
        Grid (horizontalSpacing: 23, verticalSpacing: 20){
            GridRow {
                KeypadButton(num: "1", text: "")
                KeypadButton(num: "2", text: "A B C")
                KeypadButton(num: "3", text: "D E F")
            }
            GridRow {
                KeypadButton(num: "4", text: "G H I")
                KeypadButton(num: "5", text: "J K L")
                KeypadButton(num: "6", text: "M N O")
            }
            GridRow {
                KeypadButton(num: "7", text: "P Q R S")
                KeypadButton(num: "8", text: "T U V")
                KeypadButton(num: "9", text: "W X Y Z")
            }
            GridRow {
                KeypadButton(num: "*", text: "")
                KeypadButton(num: "0", text: "+")
                KeypadButton(num: "#", text: "")
            }
            GridRow {
                KeypadButton(num: "12", text: "+", callButton: true)
                    .gridCellColumns(3)
            }
        }
    }
}


#Preview {
    KeypadTabView()
}
