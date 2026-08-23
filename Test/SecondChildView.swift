//
//  SecondChildView.swift
//  Test
//
//  Created by Nivrutti Kokane on 12/27/25.
//

import SwiftUI

struct SecondChildView: View {
    var landMark : Landmark
    var body: some View {
        NavigationView{
            VStack{
               // Image(systemName: user.photo)
                Text(landMark.name)
            }
        }
    }
}

#Preview {
    SecondChildView(
        landMark:Landmark(landmarkId: 1, name: "GOA", photo: "goi", description: "")
    )
}
