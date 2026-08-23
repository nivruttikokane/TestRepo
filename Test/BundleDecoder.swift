//
//  FileConverter.swift
//  Test
//
//  Created by Nivrutti Kokane on 12/27/25.
//

import Foundation


struct BundleDecoder{
    
    static func decodeLandmarkJsonDecoder()->[City]{
        let city = Bundle.main.path(forResource: "landmarks", ofType: "json")
        let landmark = try! Data(contentsOf: URL(fileURLWithPath: city!), options: .alwaysMapped)
        return try! JSONDecoder().decode([City].self, from: landmark)
    }
}
