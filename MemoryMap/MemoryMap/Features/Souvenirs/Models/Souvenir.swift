//
//  Souvenir.swift
//  MemoryMap
//
//  Created by Augustin Bost on 23/06/2025.
//

import Foundation
import CoreLocation

struct Souvenir: Identifiable, Hashable, Codable {
    var id = UUID()
    var titre: String
    var commentaire: String
    var latitude, longitude: Double
    var date: Date

    var location: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
