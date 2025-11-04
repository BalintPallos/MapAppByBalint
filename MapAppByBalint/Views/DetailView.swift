//
//  DetailView.swift
//  MapAppByBalint
//
//  Created by Balint Pallos on 2025. 11. 03..
//

import SwiftUI

struct DetailView: View {
    
    @EnvironmentObject private var vm : LocationsViewModel
    let location : Location
    
    var body: some View {
        ScrollView {
            VStack (alignment: .leading){
                imageSection
                    .shadow(color: .black.opacity(0.5), radius: 20)
                
                titleSection
                Divider()
                descriptionSection
                
                
                .padding()
                .background(Material.ultraThick)
                
            }
        }
        .ignoresSafeArea()
        .overlay(backButton,alignment: .topLeading)
    }
}

extension DetailView {
    private var imageSection : some View {
        TabView {
            ForEach (location.imageNames, id: \.self) { item in
                Image(item)
                    .resizable()
                    .scaledToFill()
                    .frame(width: UIScreen.main.bounds.width)
                    .clipped()
            }
        }
        .frame(height: 500)
        .tabViewStyle(PageTabViewStyle())
    }
    
    private var titleSection : some View {
        VStack (alignment: .leading, spacing: 15){
            VStack(alignment: .leading, spacing: 5) {
                Text(location.name)
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                Text(location.cityName)
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal)
    }
    private var descriptionSection : some View {
        VStack (alignment: .leading, spacing: 15){
            VStack(alignment: .leading, spacing: 16) {
                Text(location.description)
                    .font(.headline)
                    .foregroundStyle(.secondary)
                
                if let url = URL(string: location.link) {
                    Link("Read more on Wikipedia", destination: url)
                        .font(.headline)
                        .foregroundStyle(.blue)
                }
                
            }
        }
    }
    
    private var backButton : some View {

            Button {
                vm.sheetLcoation = nil
            } label: {
                Image(systemName: "xmark")
                    .font(.headline)
                    .padding(15)
                    .background(.thickMaterial, in: Circle())
                    .shadow(radius: 4)
        }
            .padding(.horizontal)
    }
}
#Preview {
    DetailView(location: LocationsDataService.locations.first!)
}
