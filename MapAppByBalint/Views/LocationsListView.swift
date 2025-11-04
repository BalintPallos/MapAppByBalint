//
//  LocationsListView.swift
//  MapAppByBalint
//
//  Created by Balint Pallos on 2025. 11. 03..
//

import SwiftUI

struct LocationsListView: View {
    @EnvironmentObject private var vm : LocationsViewModel
    
    var body: some View {
        List {
            ForEach (vm.locations) { item in
                Button {
                    vm.showNextLocation(location: item)
                } label: {
                    listRowView(item: item)
                }
                .padding(.vertical, 5)
            }
        }
    }
}

extension LocationsListView {
    
    private func listRowView(item : Location) -> some View {
        HStack {
            if let imageName = item.imageNames.first{
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 45, height: 45)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .shadow(radius: 2)
            }
            VStack (alignment: .leading){
                Text(item.name)
                    .font(.headline)
                Text(item.cityName)
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            //.background(.red)
            
        }
    }
}

#Preview {
    LocationsListView()
        .environmentObject(LocationsViewModel())
}
