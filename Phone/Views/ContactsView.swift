//
//  ContactsView.swift
//  Phone
//
//  Created by Dev Soni on 20/10/25.
//

import SwiftUI
import Contacts

struct ContactsView: View {

    @StateObject private var viewModel = ContactsViewModel()

    var body: some View {
        NavigationView {
            if let errorMessage = viewModel.errorMessage {
                VStack {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                }
            } else {
                List(viewModel.contacts, id: \.self) { contact in
                    ContactRowView(contact: contact)
                }
                .onAppear{
                    viewModel.fetchContacts()
                }
                .navigationTitle("my contacts")
            }
        }
    }
}

#Preview {
    ContactsView()
}
