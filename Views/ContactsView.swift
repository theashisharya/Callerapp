import SwiftUI

struct ContactsView: View {
    @EnvironmentObject var callManager: CallManager

    @State private var contacts: [Contact] = [
        Contact(name: "Dummy Contact", phoneNumber: "+91 98765 43210"),
        Contact(name: "Ashish Arya",   phoneNumber: "+91 99999 11111")
    ]

    @State private var showingAddContact = false
    @State private var showCallScreen = false
    @State private var searchText = ""

    // Filter for searchable list
    private var filteredContacts: [Contact] {
        guard !searchText.trimmingCharacters(in: .whitespaces).isEmpty else { return contacts }
        return contacts.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.phoneNumber.replacingOccurrences(of: " ", with: "")
                .contains(searchText.replacingOccurrences(of: " ", with: ""))
        }
    }

    var body: some View {
        NavigationView {
            List {
                // 🔹 Section 1 – Dummy Contact (tappable to call)
                Section {
                    Button {
                        let c = Contact(name: "Dummy Contact", phoneNumber: "+91 98765 43210")
                        startCall(c)
                    } label: {
                        HStack(spacing: 15) {
                            Circle()
                                .fill(Color.blue.opacity(0.2))
                                .frame(width: 55, height: 55)
                                .overlay(Image(systemName: "person.fill")
                                    .font(.system(size: 24))
                                    .foregroundColor(.blue))

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Dummy Contact").font(.headline)
                                Text("+91 98765 43210")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding(.vertical, 5)
                    }
                }

                // 🔹 Section 2 – All Contacts (tap to call, swipe to delete)
                Section(header: Text("Contacts")) {
                    ForEach(filteredContacts) { contact in
                        Button {
                            startCall(contact)
                        } label: {
                            HStack(spacing: 15) {
                                Circle()
                                    .fill(Color.gray.opacity(0.2))
                                    .frame(width: 45, height: 45)
                                    .overlay(
                                        Text(String(contact.name.prefix(1)))
                                            .font(.headline)
                                            .foregroundColor(.black)
                                    )

                                VStack(alignment: .leading, spacing: 3) {
                                    Text(contact.name).font(.headline)
                                    Text(contact.phoneNumber)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .onDelete { indexSet in
                        contacts.remove(atOffsets: indexSet)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Contacts")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddContact = true
                    } label: {
                        Image(systemName: "plus").font(.title2).foregroundColor(.blue)
                    }
                }
            }
            .searchable(text: $searchText, placement: .navigationBarDrawer, prompt: "Search")
            .sheet(isPresented: $showingAddContact) {
                AddContactView(contacts: $contacts)
            }
            // Hidden navigation to CallScreenView after tapping a contact
            .background(
                NavigationLink(
                    "",
                    destination: CallScreenView().environmentObject(callManager),
                    isActive: $showCallScreen
                ).hidden()
            )
        }
    }

    // MARK: - Helpers
    private func startCall(_ contact: Contact) {
        callManager.startCall(to: contact)
        showCallScreen = true
    }
}
