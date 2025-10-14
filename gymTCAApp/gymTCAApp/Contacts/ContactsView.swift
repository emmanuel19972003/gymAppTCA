//
//  ContactsView.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 13/08/25.
//

import SwiftUI
import ComposableArchitecture

struct ContactsView: View {
    @Bindable var store: StoreOf<ContactsFeature>
    
    var body: some View {
        NavigationStack(path: $store.scope(state: \.path, action: \.path)) {
            List {
                ForEach(store.contacts) { contact in
                    NavigationLink(state: ContactDetailFeature.State(contact: contact)) {
                        HStack {
                            Text(contact.name)
                            Spacer()
                            Image(systemName: "trash")
                                .foregroundStyle(Color.red)
                        }
                    }
                    .buttonStyle(.borderless)
                }
            }
            .navigationTitle("Contacts")
            .toolbar {
                ToolbarItem {
                    Button {
                        store.send(.addButtonTapped)
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        } destination: { store in
            ContactDetailView(store: store)
            
        }
        //                .sheet(
        //                    item: $store.scope(state: \.destination?.addContact, action: \.destination.addContact)
        //                ) { addContactStore in
        //                    NavigationStack {
        //                        AddContactView(store: addContactStore)
        //                    }
        //                }
    }
}

#Preview {
    ContactsView(store: Store(initialState: ContactsFeature.State(contacts: [
        Contact(id: UUID(), name: "Blob"),
        Contact(id: UUID(), name: "Blob Jr"),
        Contact(id: UUID(), name: "Blob Sr"),
    ],), reducer: {
        ContactsFeature()
        
    }))
}
