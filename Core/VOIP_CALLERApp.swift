import SwiftUI

@main
struct VOIP_CALLERApp: App {
    @StateObject private var callManager = CallManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(callManager)
        }
    }
}
