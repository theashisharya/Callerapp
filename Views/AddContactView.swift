//
//  AddContactView.swift
//  VOIP_CALLER
//
//  Created by Ashish Arya on 18/08/25.
//


import SwiftUI

struct AddContactView: View {
    @Environment(\.presentationMode) var presentationMode
    @Binding var contacts: [Contact]
    
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var phoneNumber = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Name")) {
                    TextField("First Name", text: $firstName)
                    TextField("Last Name", text: $lastName)
                }
                
                Section(header: Text("Phone")) {
                    TextField("Mobile Number", text: $phoneNumber)
                        .keyboardType(.phonePad)
                }
            }
            .navigationTitle("New Contact")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let newContact = Contact(name: "\(firstName) \(lastName)", phoneNumber: phoneNumber)
                        contacts.append(newContact)
                        presentationMode.wrappedValue.dismiss()
                    }
                    .disabled(firstName.isEmpty || phoneNumber.isEmpty)
                }
            }
        }
    }
}