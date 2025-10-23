//
//  ContactsViewModel.swift
//  Phone
//
//  Created by Dev Soni on 18/10/25.
//

import Foundation
import SwiftUI
import Contacts

class ContactsViewModel:ObservableObject{
    @Published var contacts: [CNContact] = []
    @Published var errorMessage: String? = nil
    
    private func privateFetchContacts() {
        print("Fetching Contacts...")
        
        // #1. get the gate keeper aka the the Contact Store again
        let store = CNContactStore()
        
        // #2. Define our shopping list the keys we want
        let keysToFetch = [
            CNContactGivenNameKey,
            CNContactFamilyNameKey,
            CNContactPhoneNumbersKey,
            CNContactImageDataKey
        ] as [CNKeyDescriptor] // we have to tell swift this is an array of "key descriptors"
        
        // #3. Create the request
        let request = CNContactFetchRequest(keysToFetch: keysToFetch)
        
        // #4. Create a temp place to store the contacts we find
        var fetchedContacts: [CNContact] = []
        
        // #5. Run the request
        do {
            try store.enumerateContacts(with: request) { (contact, stop) in
                fetchedContacts.append(contact)
            }
            
            // #6. We have finished the loop! Now Update the main UI
            // we must do this on main thread.
            
            DispatchQueue.main.async {
                self.contacts = fetchedContacts
                print("Successfully fetched \(fetchedContacts.count) contacts.")
            }
        } catch {
            print("Failed to fetch contacts:", error)
            DispatchQueue.main.async {
                        self.errorMessage = "Failed to fetch contacts: \(error.localizedDescription)"
            }
        }
    }
    
    func fetchContacts() {
        let store = CNContactStore()
        let status = CNContactStore.authorizationStatus(for: .contacts)
        switch status{
            
        case .authorized:
            print("Contact Permission Status: authed")
            self.privateFetchContacts()
            
        case .denied:
            print("Contact Permission Status: denied")
            DispatchQueue.main.async {
                self.errorMessage = "Permission to contacts denied. Please go to Settings to enable it."
            }
            
        case .notDetermined:
            // --- This is the first time asking --- aka. the official popup
            print("Contact Permission Status: notDetermined")
            store.requestAccess(for: .contacts) { (granted, error) in
                // Following part runs AFTER the user taps "Allow" or "Don't Allow"
                if let error = error {
                    // Something went wrong
                    print("Failed to request access:", error)
                    return
                }
                
                
                // USER CHOICE: Allow
                if granted {
                    print("User allowed access to contacts")
                    DispatchQueue.main.async { // Update the UI from the main thread
                        self.privateFetchContacts()
                    }
                } else {
                    // USER CHOICE: Don't Allow
                    print("Access Denied")
                    DispatchQueue.main.async {
                        self.errorMessage = "Permission to contacts denied. Please go to Settings to enable it."
                    }
                }
            }
            
        case .restricted:
            // --- STATUS: You're not allowed to ask ---
            print("Status: Restricted")
                    DispatchQueue.main.async {
                        self.errorMessage = "Contact access is restricted (e.g., by Parental Controls)."
                    }
        case .limited:
            print("Contact Permission Status: limited")
            
        @unknown default:
            print("Unknown error")
        }
    }
}
