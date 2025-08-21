//
//  likePreson.swift
//  project1
//
//  Created by subin kurian on 19/08/25.
//

import SwiftUI

struct likePreson: View {
    @ObservedObject var profileModel: profileModel
    
    var body: some View {
        List(profileModel.likedprofiles) { profile in
            Text(profile.name)
        }
        
    }
}

//#Preview {
//    likePreson(profileModel: profileModel)
//}


//ForEach(0..<profileVM.profiles.count, id: \.self) { i in
//    if profileVM.profiles[i].like{
//        Text(profileVM.profiles[i].name)
//    }
//    
//}
