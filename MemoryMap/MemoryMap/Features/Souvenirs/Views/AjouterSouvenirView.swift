//
//  AjouterSouvenirView.swift
//  MemoryMap
//
//  Created by Augustin Bost on 23/06/2025.
//

import SwiftUI
import MapKit

struct AjouterSouvenirView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: SouvenirViewModel

    @State private var titre = ""
    @State private var commentaire = ""

    
    @StateObject private var searchService = LocationSearchService()
    @State private var selectedLocation: String = ""


    var body: some View {

        NavigationView {
            Form {
                Section("Titre") {
                    TextField("Titre", text: $titre)
                }

                Section("Commentaire") {
                    TextField("Commentaire", text: $commentaire)
                }
                
                Form {
                            Section("Localisation") {
                                TextField("Localisation", text: $searchService.queryFragment)
                            }

                            if !searchService.suggestions.isEmpty {
                                Section("Suggestions") {
                                    List(searchService.suggestions, id: \.self) { suggestion in
                                        VStack(alignment: .leading) {
                                            Text(suggestion.title)
                                                .fontWeight(.medium)
                                            if !suggestion.subtitle.isEmpty {
                                                Text(suggestion.subtitle)
                                                    .font(.caption)
                                                    .foregroundColor(.gray)
                                            }
                                        }
                                        .onTapGesture {
                                            selectedLocation = suggestion.title
                                            searchService.queryFragment = suggestion.title
                                            searchService.suggestions = []
                                            // Cacher la liste
                                        }
                                    }
                                }
                            }
                        }
                }
            }
            .navigationTitle("Nouveau souvenir")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Ajouter") {
                        let nouveau = Souvenir(
                            titre: titre,
                            commentaire: commentaire,
                            latitude: 48.8566,
                            longitude: 2.3522,
                            date: Date()
                        )
                        viewModel.ajouterSouvenir(nouveau)
                        dismiss()
                    }
                }
            }
        }
    }

