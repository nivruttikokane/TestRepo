//
//  ContentView.swift
//  Test
//
//  Created by Nivrutti Kokane on 12/25/25.
//

import SwiftUI
import Combine
struct ContentView: View {
    
    let city = BundleDecoder.decodeLandmarkJsonDecoder()
    
    var body: some View {
        
            NavigationView{
                List{
                    ForEach(city,id: \.cityId) { city in
                        Section(header: Text(city.name)){
                            ForEach(city.landmarks, id: \.landmarkId){
                                landmark in
                                NavigationLink(
                                    destination: SecondChildView(landMark: landmark)){
                                        FirstChildView(landMark: landmark)
                                    }
                            }
                        }
                        
                    }
                }.navigationTitle("User List")
            }
        }
        
    }


#Preview {
    ContentView()
}

struct Landmark : Decodable
{
    let landmarkId : Int
    let name, photo, description: String
}

struct City : Decodable
{
    let cityId: Int
    let name: String
    let landmarks: [Landmark]
}
