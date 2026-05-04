//
//  SouvenirListView.swift
//  MemoryMap
//
//  Created by Augustin Bost on 23/06/2025.
//

import SwiftUI
import MapKit

struct SouvenirListView: View {
    @StateObject private var viewModel = SouvenirViewModel()
    @State private var showModal = false
    @State private var selectedSouvenir: Souvenir?
    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        VStack {
            Text("MemoryMap")
                .font(.title)
                .padding(.bottom, 5)
            

            HStack {
                ButtonApp(action: {showModal = true}, label: "Ajouter un souvenir")
                
                
                ButtonApp(action:{
                    withAnimation {
                        cameraPosition = .automatic
                    }
                }, label: "Recentrer")
                .cornerRadius(10)
                .padding(3)
            }
            .frame(maxWidth: .infinity)
            .padding(20)


            
            SouvenirMapView(cameraPosition: $cameraPosition, souvenirs: viewModel.souvenirs)
        }
            
            
            
        HStack {
            
            Text("Destination")
                .font(.headline)
                .padding()
            Picker("Destination", selection: $selectedSouvenir) {
                ForEach(viewModel.souvenirs) { souvenir in
                    Text(souvenir.titre).tag(Optional(souvenir))
                }
            }
            .pickerStyle(MenuPickerStyle())
            .onChange(of: selectedSouvenir) { oldValue, newValue in
                if let souvenir = newValue {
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



        .sheet(isPresented: $showModal) {
            AjouterSouvenirView(viewModel: viewModel)
        }
    }
}
