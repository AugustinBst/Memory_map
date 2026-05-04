//
//  MemoryMapApp.swift
//  MemoryMap
//
//  Created by Augustin Bost on 23/03/2025.
//

import SwiftUI

@main
struct MemoryMapApp: App {
    var body: some Scene {
        WindowGroup {
            SouvenirListView()
        }
    }
}
#Preview {
    SouvenirListView()
}
