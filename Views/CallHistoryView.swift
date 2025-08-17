import SwiftUI

struct CallHistoryView: View {
    @EnvironmentObject var callManager: CallManager
    
    var body: some View {
        NavigationView {
            List {
                ForEach(callManager.callHistory) { record in
                    HStack(spacing: 12) {
                        Image(systemName: icon(for: record.type))
                            .foregroundColor(color(for: record.type))
                            .frame(width: 25)
                        
                        VStack(alignment: .leading, spacing: 3) {
                            Text(record.contact.name)
                                .font(.headline)
                            Text(formattedDate(record.date))
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Recents")
        }
    }
    
    // Helpers
    private func icon(for type: CallType) -> String {
        switch type {
        case .incoming: return "phone.fill.arrow.down.left"
        case .outgoing: return "phone.fill.arrow.up.right"
        case .missed:   return "phone.down.fill"
        }
    }
    
    private func color(for type: CallType) -> Color {
        switch type {
        case .incoming: return .green
        case .outgoing: return .blue
        case .missed:   return .red
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}
