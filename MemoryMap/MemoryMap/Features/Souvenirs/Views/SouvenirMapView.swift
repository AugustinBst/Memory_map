//
//  SouvenirMapView.swift
//  MemoryMap
//
//  Created by Augustin Bost on 23/06/2025.
//


import SwiftUI
import MapKit

struct SouvenirMapView: View {
    @Binding var cameraPosition: MapCameraPosition
    let souvenirs: [Souvenir]

    var body: some View {
        Map(position: $cameraPosition) {
            ForEach(souvenirs) { souvenir in
                Marker(souvenir.titre, coordinate: souvenir.location)
                    .tint(.purple)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .gray.opacity(0.8), radius: 8, x: 0, y: 5)
        .padding(.horizontal)
        .frame(height: 500)
    }
}

