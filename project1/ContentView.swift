//
//  ContentView.swift
//  project1
//
//  Created by subin kurian on 18/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var tapCount=0
    @State private var showPreview=false
    @State private var btnposition=CGSize.zero
    
   
    var body: some View {
    
        VStack(spacing : 30) {
            Text("Tap Me \(tapCount)")
                .padding()
                .font(.largeTitle)
                .background(Color.yellow)
                .foregroundStyle(.black)
            
                .cornerRadius(20)
                .onTapGesture {
                    tapCount+=1
                    let generated = UIImpactFeedbackGenerator(style: .rigid)
                    generated.impactOccurred()
                }
            
            
            Text(showPreview ? "long press" : " Hold tap")
                .padding()
                .font(.largeTitle)
                .background(Color.yellow)
                .foregroundStyle(.black)
            
                .cornerRadius(20)
                
            
                .onLongPressGesture {
                    showPreview.toggle()
                    let generated = UIImpactFeedbackGenerator(style: .soft)
                    generated.impactOccurred()
                }
            Text("btn position on drag me : \(btnposition)")
                .padding()
                .font(.title)
                .background(Color.yellow)
                .foregroundStyle(.black)
            
                .cornerRadius(20)
                .offset(btnposition)
                .gesture(DragGesture()
                    .onChanged{
                        Gesture in
                        btnposition=Gesture.translation
                    }
                    .onEnded{
                        _ in
                        btnposition=CGSize.zero
                        let generated = UIImpactFeedbackGenerator(style: .heavy)
                        generated.impactOccurred()
                    })
                
        }
        
    }
}

#Preview {
    ContentView()
}
