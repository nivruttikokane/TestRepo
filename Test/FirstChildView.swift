//
//  ChildView.swift
//  Test
//
//  Created by Nivrutti Kokane on 12/26/25.
//

import SwiftUI

struct FirstChildView: View {
    var landMark : Landmark
    var body: some View {
        HStack{
            Image(landMark.photo)
                .resizable()
                .frame(width: 50, height: 50,alignment: .center)
            Text(landMark.name)
            
            //Test lines
        }
    }
}
#Preview {
    FirstChildView(
        landMark: Landmark(landmarkId: 1, name: "GOA", photo: "goi", description: "test")
    )
}
