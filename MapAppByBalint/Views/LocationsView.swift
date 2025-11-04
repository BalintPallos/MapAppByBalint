//
//  LocationsView.swift
//  MapAppByBalint
//
//  Created by Balint Pallos on 2025. 10. 31..
//

import SwiftUI
import MapKit


struct LocationsView: View {
    
    @EnvironmentObject private var vm : LocationsViewModel
    
    var body: some View {
        ZStack {
            Map(position: $vm.mapRegion) {
                ForEach(vm.locations) { location in
                    Marker(location.name, coordinate: location.coordinates)
                        .tint(.blue)
                    
                }
            }
            
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                header
                .padding()
                
                Spacer()
                
                ZStack {
                    ForEach(vm.locations) { item in
                        if vm.mapLocation == item {
                            LocationPreviewView(location: item)
                                .shadow(color: .black.opacity(0.3), radius: 20)
                                .padding()
                                .transition(.asymmetric(
                                    insertion: .move(edge : .trailing), removal: .move(edge: .leading)))
                        }
                    }
                }
            }
        }
        
    }
}


extension LocationsView {
    private var header : some View {
        VStack {
            Button(action: vm.toogleLocationsList) {
                Text(vm.mapLocation.name + ", " + vm.mapLocation.cityName)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
                    .frame(height: 50)
                    .frame(maxWidth: .infinity)
                    .animation(.none, value: vm.mapLocation)
                    .overlay(alignment: .trailing) {
                        Image(systemName: "arrow.down")
                            .font(.headline)
                            .foregroundStyle(.primary)
                            .padding()
                            .rotationEffect(Angle(degrees: vm.showLocationsList ? 180 : 0))
                        
                    }
            }
            if vm.showLocationsList {
                LocationsListView()
            }
            
        }
        .sheet(item: $vm.sheetLcoation, onDismiss: nil)  { location in
            DetailView(location: location)
        }
        .background(.thinMaterial,  in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 15)
    }
}

#Preview {
    LocationsView()
        .environmentObject(LocationsViewModel())
}
