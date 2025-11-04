//
//  LocationviewModel.swift
//  MapAppByBalint
//
//  Created by Balint Pallos on 2025. 11. 03..
//

import SwiftUI
import Foundation
internal import Combine
import MapKit

class LocationsViewModel : ObservableObject {

    // all loaded locations
    @Published var locations : [Location]
    
    // Current location on the map
    @Published var mapLocation : Location {
        didSet {
            updateMapRegion(location: mapLocation)
        }
    }
    
    // current region on map
    @Published var mapRegion : MapCameraPosition
    let mapSpan = MKCoordinateSpan(latitudeDelta: 0.015, longitudeDelta: 0.015)
    
    // show lsit of locations
    @Published var showLocationsList : Bool = false
    
    // show location detail view sheet
    @Published var sheetLcoation : Location? = nil
    
    init() {
        let locations = LocationsDataService.locations
        self.locations = locations
        self.mapLocation = locations.first!
        
        self.mapRegion = .region(
                    MKCoordinateRegion(
                        center: locations.first!.coordinates,
                        span: mapSpan
                    ))
        
        updateMapRegion(location: locations.first!)
    }
    
    private func updateMapRegion(location : Location) {
        withAnimation(.easeInOut){
            mapRegion = .region(
                            MKCoordinateRegion(
                                center: location.coordinates,
                                span: mapSpan))
        }
    }
    
     public func toogleLocationsList() {
        withAnimation(.easeInOut) {
            showLocationsList = !showLocationsList
        }
    }
    public func showNextLocation(location: Location) {
        withAnimation(.easeInOut) {
            mapLocation = location
            showLocationsList = false
        }
    }
    
    public func nextButtonPressed() {
        
        // a mostani index
        guard let currentIndex  = locations.firstIndex( where: {$0 == mapLocation}) else {
            print("Could not fint current location")
            return
        }
        
        // index ellenőrzés ha a végén vagyunk ne dobjon errort
        
        let nextIndex = currentIndex + 1
        
        guard locations.indices.contains(nextIndex) else {
            
            guard let firstLocation = locations.first else {return}
            showNextLocation(location: firstLocation)
            return
        }
        
        // következö index valid
        let nextLocation = locations[nextIndex]
        showNextLocation(location: nextLocation)
        
    }
}


