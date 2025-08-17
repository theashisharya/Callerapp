import Foundation

enum CallType {
    case incoming, outgoing, missed
}

struct CallRecord: Identifiable {
    let id = UUID()
    var contact: Contact
    var type: CallType
    var date: Date
}
