//
//  ButtonView.swift
//  MemoryMap
//
//  Created by Augustin Bost on 25/06/2025.
//

import SwiftUI
import MapKit

struct ButtonApp: View {
    let action: () -> Void
    let label: String
    var body: some View {
        Button(action: action) {
            Text(label)
        }
        .padding()
        .background(Color.green.opacity(0.2))
        .foregroundColor(.green)

        .cornerRadius(8)

    }
}

