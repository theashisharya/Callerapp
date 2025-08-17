//
//  KeypadSheet.swift
//  VOIP_CALLER
//
//  Created by Ashish Arya on 18/08/25.
//


import SwiftUI

struct KeypadSheet: View {
    @EnvironmentObject var callManager: CallManager
    @Environment(\.dismiss) private var dismiss
    @State private var digits: String = ""

    let rows: [[(String, String)]] = [
        [("1",""),("2","ABC"),("3","DEF")],
        [("4","GHI"),("5","JKL"),("6","MNO")],
        [("7","PQRS"),("8","TUV"),("9","WXYZ")],
        [("*",""),("0","+"),("#","")]
    ]

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                Text(digits).font(.largeTitle).padding(.top, 12)

                ForEach(0..<rows.count, id: \.self) { r in
                    HStack(spacing: 18) {
                        ForEach(0..<rows[r].count, id: \.self) { c in
                            let key = rows[r][c]
                            Button {
                                digits.append(key.0)
                            } label: {
                                Circle()
                                    .fill(Color.gray.opacity(0.15))
                                    .frame(width: 76, height: 76)
                                    .overlay(
                                        VStack(spacing: 2) {
                                            Text(key.0).font(.title).foregroundColor(.primary)
                                            if !key.1.isEmpty {
                                                Text(key.1).font(.caption2).foregroundColor(.secondary)
                                            }
                                        }
                                    )
                            }
                        }
                    }
                }

                Button("Hide Keypad") { dismiss() }
                    .padding(.top, 8)

                Spacer()
            }
            .padding(.horizontal, 20)
            .navigationTitle("Keypad")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        if !digits.isEmpty { digits.removeLast() }
                    } label: { Image(systemName: "delete.left") }
                }
            }
        }
    }
}