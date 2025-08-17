//
//  Call.swift
//  VOIP_CALLER
//
//  Created by Ashish Arya on 18/08/25.
//


import Foundation

struct Call: Identifiable {
    let id: UUID
    let callerName: String
    let isIncoming: Bool
    let timestamp: Date
}