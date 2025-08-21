//
//  Card.swift
//  project1
//
//  Created by subin kurian on 18/08/25.
//

import SwiftUI

struct Card: View {
    @State private var sheetShown: Bool = false
    @State private var index: Int = 0
    @State private var like=[]
    @StateObject var profileModel = profileModel()
//    let profiles: [profile]=[
//        profile(image: "profile1", name: "Aleena", age: 25, location: "Kollam"),
//        profile(image: "profile2", name: "Ann Mariya", age: 20, location: "Kochi"),
//        profile(image:"profile3", name: "Sree Lakshmi", age: 19, location: "Thiruvantapuram"),
//        profile(image:"profile6", name: "Vishnu", age: 24, location: "Alappuzha"),
//        profile(image: "profile5", name:"Younuz" , age: 25, location:"vadakkara" )
//    ]
    @State private var isLiked: Bool = false
    @State private var position = CGSize.zero
    @State private var rotation: Double=0.0
    var body: some View {
        
        NavigationStack{
            ZStack{
                
                RoundedRectangle(cornerRadius: 20)
                    .fill(isLiked ? Color.green : Color.red)
                    .frame(width: 350 ,height: 550)
                //                .shadow(radius: 10)
                    .overlay(
                        Image(profileModel.profiles[index].image)
                            .resizable()
                        //                .scaledToFit()
                            .cornerRadius(20)
                            .frame(width: .infinity ,height: .infinity)
                        //            Text(isLiked ? "Liked" :"swipe me")
                        //                
                        //                .font(.headline)
                        //                .foregroundColor(.white)
                        //                .padding()
                            .overlay(
                                VStack{
                                    Spacer()
                                    HStack{
                                        
                                        Text(profileModel.profiles[index].name)
                                            .foregroundStyle(.white)
                                            .font(.system(size: 26))
                                        
                                        Spacer()
                                    }
                                    HStack{
                                        
                                        Text(String((profileModel.profiles[index].age)))
                                            .foregroundStyle(.white)
                                            .font(.caption)
                                        Text("|")
                                            .bold()
                                            .foregroundStyle(.white)
                                            .font(.caption)
                                        Text(profileModel.profiles[index].location)
                                            .foregroundStyle(.white)
                                            .font(.caption)
                                        
                                        Spacer()
                                    }
                                    
                                }
                                    .padding()
                            )
                    )
                    .offset(position)
                    .rotationEffect(.degrees(rotation))
                    .gesture(DragGesture()
                        .onChanged{
                            Gesture in
                            position=Gesture.translation
                            rotation=Double(position.width)/20
                        }
                        .onEnded{
                            _ in
                            if abs(position.width)>100{
                                isLiked=position.width>0
                                if isLiked{
                                    profileModel.toggleLike(at: index)
                                    print(profileModel.profiles[index].like)
                                  
                                    
                                }
                                if profileModel.profiles.count-1>index{
                                    index=index+1
                                }
                                else {
                                    index=0
                                }
                                let generated = UIImpactFeedbackGenerator(style: .medium)
                                generated.impactOccurred()
                            }
                            
                            position=CGSize.zero
                            rotation=0.0
                            
                        }
                             
                    )
                
                    .animation(.bouncy(), value: position)
                    .shadow(color:(isLiked ? Color.green : Color.red).opacity(0.1),radius: 10,x: 0,y: 5)
            }
            .frame(maxHeight: .infinity)
            Button {
            sheetShown=true
            } label: {
                Image(systemName: "heart.circle")
            }
            .sheet(isPresented: $sheetShown) {
                likePreson(profileModel: profileModel)   // The view that will show in sheet
                    }
        }
    }
}

#Preview {
    Card()
}
