//
//  LocationPreviewView.swift
//  MapAppByBalint
//
//  Created by Balint Pallos on 2025. 11. 03..
//

import SwiftUI

struct LocationPreviewView: View {
    
    @EnvironmentObject private var vm : LocationsViewModel
    
    let location : Location
    
    var body: some View {
        
        HStack (alignment: .bottom){
            VStack (alignment: .leading,spacing: 16) {
                imageSection
                titleSection
            }
            
            VStack (spacing: 8){
                learnMoreButton
                nextButton
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Material.thinMaterial)
                .offset(y: 50)
        )
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}


extension LocationPreviewView {
    private var imageSection : some View {
        ZStack {
            if let imageName = location.imageNames.first {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            }
        }
        .padding(5)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
    
    private var titleSection : some View {
        VStack (alignment: .leading) {
            Text(location.name)
                .font(.title2)
                .fontWeight(.bold)
            Text(location.cityName)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var learnMoreButton : some View {
        Button  {
            vm.sheetLcoation = location
        } label: {
            Text("Learn More")
                .font(.headline)
                .frame(width: 110, height: 35)
        }
        .buttonStyle(.borderedProminent)
    }
    private var nextButton : some View {
        Button  {
            vm.nextButtonPressed()
        } label: {
            Text("Next")
                .font(.headline)
                .frame(width: 110, height: 35)
        }
        .buttonStyle(.bordered)
    }
    
}

#Preview {
    ZStack {
        Color.white.ignoresSafeArea()
        LocationPreviewView(location: LocationsDataService.locations.first!)
            .padding()
    }
    .environmentObject(LocationsViewModel())
}
