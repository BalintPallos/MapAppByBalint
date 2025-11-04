//
//  MapAppByBalintApp.swift
//  MapAppByBalint
//
//  Created by Balint Pallos on 2025. 10. 31..
//

import SwiftUI

@main
struct MapAppByBalintApp: App {
    
    @StateObject private var vm = LocationsViewModel()
    
    var body: some Scene {
        WindowGroup {
            LocationsView()
                .environmentObject(vm)
        }
    }
}
