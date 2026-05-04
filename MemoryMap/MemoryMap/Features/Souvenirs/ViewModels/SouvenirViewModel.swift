//
//  SouvenirViewModel.swift
//  MemoryMap
//
//  Created by Augustin Bost on 23/06/2025.
//

import UIKit
import MapKit


class SouvenirViewModel: ObservableObject {
    @Published var souvenirs: [Souvenir] = [
        Souvenir(titre: "Voyage en Lituanie", commentaire: "Erasmus Tek4", latitude: 54.6872, longitude: 25.2797, date: Date()),
        Souvenir(titre: "Voyage en Suisse", commentaire: "Balade dans Neuchâtel", latitude: 46.9910, longitude: 6.9293, date: Date()),
        Souvenir(titre: "Voyage chez LunaBee", commentaire: "Visite de LunaBEE", latitude: 45.564671, longitude: 5.923991, date: Date())
    ]
    
    func ajouterSouvenir(_ souvenir: Souvenir) {
        souvenirs.append(souvenir)
    }
}

