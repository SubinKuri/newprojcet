//
//  profileModel.swift
//  project1
//
//  Created by subin kurian on 19/08/25.
//

import Foundation
class profileModel: ObservableObject{
//    var like:Bool=false
//    @Published var profiles: [profile]=[
//        profile(image: "profile1", name: "Aleena", age: 25, location: "Kollam",like: like),
//        profile(image: "profile2", name: "Ann Mariya", age: 20, location: "Kochi",like: like),
//        profile(image:"profile3", name: "Sree Lakshmi", age: 19, location: "Thiruvantapuram",like: like),
//        profile(image:"profile6", name: "Vishnu", age: 24, location: "Alappuzha",like: like),
//        profile(image: "profile5", name:"Younuz" , age: 25, location:"vadakkara" ,like:like)
//    ]
    @Published var profiles: [profile] = [
           profile(image: "profile1", name: "Aleena", age: 25, location: "Kollam",like: false),
           profile(image: "profile2", name: "Ann Mariya", age: 20, location: "Kochi",like: false),
           profile(image: "profile3", name: "Sree Lakshmi", age: 19, location: "Thiruvananthapuram",like:false),
           profile(image: "profile6", name: "Vishnu", age: 24, location: "Alappuzha",like:false),
           profile(image: "profile5", name: "Younuz", age: 25, location: "Vadakkara",like:false),
           
       ]
    
    @Published var likedprofiles: [profile] = []
    func toggleLike(at index: Int) {
        var currtent = profiles[index] //0
        
        currtent.like = true
        
        likedprofiles.append(currtent)
        }
        

}
//    func likedInfo(){
////        let currtent=profiles.index
////        let likeProfile=profile(image:currtent.image,name:currtent.name,age:currtent.age,location:currtent.location,like:true)
////        profiles.append(likeProfile)
//    }



