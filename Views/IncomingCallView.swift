//
//  IncomingCallView.swift
//  VOIP_CALLER
//
//  Created by Ashish Arya on 18/08/25.
//


import SwiftUI

struct IncomingCallView: View {
    var body: some View {
        VStack(spacing: 30) {
            Text("Incoming Call from John")
                .font(.title)
                .padding()

            HStack {
                Button("Decline") {
                    print("Call declined")
                }
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(8)

                Button("Accept") {
                    print("Call accepted")
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
        }
        .padding()
    }
}