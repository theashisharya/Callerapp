import SwiftUI

struct DialerView: View {
    @EnvironmentObject var callManager: CallManager
    @State private var enteredNumber: String = ""
    @State private var showCallScreen = false
    
    // 🔹 Each button has a unique ID (first string is number/symbol, second string is letters)
    let keypad: [[(id: String, number: String, letters: String)]] = [
        [("1","1",""), ("2","2","ABC"), ("3","3","DEF")],
        [("4","4","GHI"), ("5","5","JKL"), ("6","6","MNO")],
        [("7","7","PQRS"), ("8","8","TUV"), ("9","9","WXYZ")],
        [("*","*",""), ("0","0","+"), ("⌫","⌫","")]
    ]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                
                // 🔹 Display entered number
                Text(enteredNumber.isEmpty ? "Enter Number" : enteredNumber)
                    .font(.largeTitle)
                    .padding(.top, 40)
                NavigationView {
                    VStack(spacing: 20) {
                        // 🔹 Display entered number
                        Text(enteredNumber.isEmpty ? "Enter Number" : enteredNumber)
                            .font(.largeTitle)
                            .padding(.top, 40)

                        // ... rest of your code ...
                    }
                    .navigationTitle("Keypad")
                    .onAppear {
                        enteredNumber = ""   // ✅ reset dialer after call ends
                    }
                }
                
                // 🔹 Keypad
                VStack(spacing: 15) {
                    ForEach(keypad, id: \.self[0].id) { row in
                        HStack(spacing: 20) {
                            ForEach(row, id: \.id) { key in
                                if key.number == "⌫" {
                                    backspaceButton()
                                } else {
                                    dialButton(number: key.number, letters: key.letters)
                                }
                            }
                        }
                    }
                }
                
                // 🔹 Call Button
                Button(action: {
                    if !enteredNumber.isEmpty {
                        let dummyContact = Contact(name: enteredNumber, phoneNumber: enteredNumber)
                        callManager.startCall(to: dummyContact)
                        showCallScreen = true
                    }
                }) {
                    Image(systemName: "phone.fill")
                        .foregroundColor(.white)
                        .frame(width: 80, height: 80)
                        .background(Color.green)
                        .clipShape(Circle())
                }
                .padding(.top, 20)
                
                Spacer()
            }
            .navigationTitle("Keypad")
            .background(
                NavigationLink("", destination: CallScreenView().environmentObject(callManager), isActive: $showCallScreen)
                    .hidden()
            )
        }
    }
    
    // MARK: - Dial Button
    private func dialButton(number: String, letters: String) -> some View {
        Button(action: {
            if number == "0" {
                enteredNumber.append("0")
            } else if number == "*" || number == "#" {
                enteredNumber.append(number)
            } else {
                enteredNumber.append(number)
            }
        }) {
            Circle()
                .fill(Color.gray.opacity(0.2))
                .frame(width: 80, height: 80)
                .overlay(
                    VStack(spacing: 2) {
                        Text(number)
                            .font(.title)
                            .foregroundColor(.black)
                        if !letters.isEmpty {
                            Text(letters)
                                .font(.caption2)
                                .foregroundColor(.gray)
                        }
                    }
                )
        }
        .simultaneousGesture(
            number == "0" ? LongPressGesture().onEnded { _ in
                enteredNumber.append("+")
            } : nil
        )
    }
    
    // MARK: - Backspace Button
    private func backspaceButton() -> some View {
        Button(action: {
            if !enteredNumber.isEmpty {
                enteredNumber.removeLast()
            }
        }) {
            Circle()
                .fill(Color.gray.opacity(0.2))
                .frame(width: 80, height: 80)
                .overlay(
                    Image(systemName: "delete.left.fill")
                        .font(.title2)
                        .foregroundColor(.black)
                )
        }
    }
}
