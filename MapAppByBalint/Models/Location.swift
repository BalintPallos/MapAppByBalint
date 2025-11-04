//
//  Location.swift
//  MapAppByBalint
//
//  Created by Balint Pallos on 2025. 10. 31..
//

import Foundation
import MapKit

struct Location : Identifiable, Equatable {
    
    let name : String
    let cityName : String
    let coordinates : CLLocationCoordinate2D
    let description : String
    let imageNames : [String]
    let link : String
    
    // identifialble
    var id: String {
        name + cityName
    }
    
    // not in use, but if I want to fint the simular ones
    static func == (lhs: Location, rhs: Location) -> Bool {
        return lhs.id == rhs.id
    }
}
