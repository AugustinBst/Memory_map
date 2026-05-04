//
//  ContentView.swift
//  MemoryMap
//
//  Created by Augustin Bost on 23/03/2025.
//

import SwiftUI
import MapKit
import CoreLocation


struct Souvenirs: Identifiable, Hashable, Codable {
    var id = UUID()
    var titre: String
    var commentaire: String
    var latitude, longitude: Double
    var date: Date
    var location: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}





struct ContentView: View {
    
    let souvenirs: [Souvenirs] = [
        Souvenirs(titre: "Voyage en Lituanie", commentaire: "Erasmus Tek4", latitude: 54.6872, longitude: 25.2797, date: Date()),
        Souvenirs(titre: "Voyage en Suisse", commentaire: "Balade dans Neuchâtel", latitude: 46.9910, longitude: 6.9293, date: Date())
    ]

    
    @State private var selectedSouvenir: Souvenirs?
    @State private var cameraPosition: MapCameraPosition = .automatic
    @State private var region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 0.0, longitude: 0.0), span: MKCoordinateSpan(latitudeDelta: 5.0, longitudeDelta: 5.0)
    )
    @State var isAddingSouvenir = false

    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, MemoryMap!")
                .padding(2)
            Button("Ajouter un souvenir") {}
                .padding()
                .background(Color.blue.opacity(0.1)).cornerRadius(10)

            
            List {
                ForEach(self.souvenirs, id: \.titre) { souvenir in
                    Text(souvenir.titre)
                }
            }
            
        }
        .frame(width: 380, height: 150)

        
        
        

        VStack(alignment: .center, spacing: 1) {
            MapKit.Map(position: $cameraPosition) {
                ForEach(souvenirs) { souvenir in
                    Marker(souvenir.titre, coordinate: souvenir.location)
                        .tint(.purple)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: .gray.opacity(0.8), radius: 8, x: 0, y: 5)
            .padding(.horizontal)
            .menuStyle( ButtonMenuStyle())
            .frame(width: 380, height: 400)
            
            
            List {
                Picker("Destination", selection: $selectedSouvenir) {
                    ForEach(souvenirs) { souvenir in
                        /*@START_MENU_TOKEN@*/Text(souvenir.titre)/*@END_MENU_TOKEN@*/.tag(Optional(souvenir))
                    }
                    .onChange (of: selectedSouvenir)
                    {
                        if let souvenir = selectedSouvenir {
                            withAnimation {
                                cameraPosition = .region(
                                    MKCoordinateRegion(
                                        center: souvenir.location,
                                        span: MKCoordinateSpan(latitudeDelta: 3.0, longitudeDelta: 3.0)
                                    )
                                )
                            }
                        }
                    }
                }
                Button("Recentrer la carte"){
                    withAnimation {
                        cameraPosition = .automatic
                    }
                }
                    .frame(maxWidth: .infinity, alignment: .center).padding()
                    .background(Color.blue.opacity(0.1)).cornerRadius(10)
            }

        }
    }
}

