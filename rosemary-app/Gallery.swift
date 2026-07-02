//
//  Gallery.swift
//  Playing in Swift
//
//  Created by Erin Albright Poulsen on 6/11/26.
//

import SwiftUI

struct Gallery: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.cyan,.blue], startPoint: .topLeading, endPoint: .bottomTrailing)
            ScrollView{
                VStack{
                    Spacer(minLength: 30)
                    Image("Two")
                        .resizable()
                        .scaledToFit()
                        .padding(.all)
                    Image("Three")
                        .resizable()
                        .scaledToFit()
                        .padding(.all)
                    Image("Four")
                        .resizable()
                        .scaledToFit()
                        .padding(.all)
                    Image("Five")
                        .resizable()
                        .scaledToFit()
                        .padding(.all)
                    Image("Six")
                        .resizable()
                        .scaledToFit()
                        .padding(.all)
                    Image("Seven")
                        .resizable()
                        .scaledToFit()
                        .padding(.all)
                    Image("Eight")
                        .resizable()
                        .scaledToFit()
                        .padding(.all)
                    Image("Nine")
                        .resizable()
                        .scaledToFit()
                    Image("Thirteen")
                        .resizable()
                        .scaledToFit()
                        .padding(.all)
                }
                .padding()
            }
        }
        .edgesIgnoringSafeArea(.all)
    }
}
#Preview {
    Gallery()
}
