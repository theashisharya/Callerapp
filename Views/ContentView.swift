import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ContactsView()
                .tabItem {
                    Label("Contacts", systemImage: "person.2.fill")
                }
            
            CallHistoryView()
                .tabItem {
                    Label("Recents", systemImage: "clock.fill")
                }
            
            DialerView()
                .tabItem {
                    Label("Keypad", systemImage: "circle.grid.3x3.fill")
                }
        }
    }
}
