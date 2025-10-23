//
//  ContactRowView.swift
//  Phone
//
//  Created by Dev Soni on 20/10/25.
//

import SwiftUI
import Contacts

struct ContactRowView: View {
    
    let contact: CNContact
    
    var body: some View {
        HStack(spacing: 15) {
            
            // --- Contact Photo ---
            // We have to check if the image data exists
            if let imageData = contact.imageData,
               let uiImage = UIImage(data: imageData) {
                
                // If it does, create a SwiftUI Image from it
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.gray, lineWidth: 1))
                
            } else {
                
                // If no photo, show a placeholder
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .foregroundColor(.gray)
            }
            
            // --- Contact Info ---
            VStack(alignment: .leading) {
                
                // Full Name
                Text("\(contact.givenName) \(contact.familyName)")
                    .font(.headline)
                
                // First Phone Number (if it exists)
                if let firstPhoneNumber = contact.phoneNumbers.first {
                    Text(firstPhoneNumber.value.stringValue)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 5) // Adds a little space
    }
}



#Preview {
    ContactRowView(contact: CNContact())
}
