//
//  profile.swift
//  project1
//
//  Created by subin kurian on 19/08/25.
//

import Foundation

struct profile: Identifiable {
    
    var id = UUID()
    var image:String
    var name:String
    var age:Int
    var location:String
    var like:Bool
}
