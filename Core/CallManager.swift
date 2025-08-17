import Foundation

class CallManager: ObservableObject {
    @Published var activeCall: CallRecord? = nil
    @Published var callHistory: [CallRecord] = []

    // Live call states
    @Published var isMuted = false
    @Published var isSpeakerOn = false
    @Published var isVideoOn = false
    @Published var isOnHold = false
    @Published var showKeypad = false

    func startCall(to contact: Contact) {
        activeCall = CallRecord(contact: contact, type: .outgoing, date: Date())
        resetStates()
    }

    func endCall(missed: Bool = false) {
        if var ended = activeCall {
            if missed { ended.type = .missed }
            callHistory.insert(ended, at: 0)
        }
        activeCall = nil
        resetStates()
    }

    private func resetStates() {
        isMuted = false
        isSpeakerOn = false
        isVideoOn = false
        isOnHold = false
        showKeypad = false
    }
}
