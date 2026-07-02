//
//  AboutTab.swift
//  Playing in Swift
//
//  Created by Erin Albright Poulsen on 6/9/26.
//

import SwiftUI



struct AboutTab: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.mint,.green], startPoint: .topLeading, endPoint: .bottomTrailing)
            VStack{
                Image("Two")
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 50))
                    .padding(.all)
                
                Text("Rosemary")
                    .foregroundStyle(LinearGradient(colors: [.white, .yellow], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .font(.custom("SuperChiby", size: 60))
                
                Rectangle()
                    .fill(Color.yellow)
                    .frame(height: 2)
                    .padding()
                    
                
                Text("Birthday: May 7th, 2012")
                Text("Born in Omaha Nebraska")
                Text("Daughter of Mary")
               
                Rectangle()
                    .fill(Color.yellow)
                    .frame(height: 2)
                    .padding()
               
                Text("Nicknames:")
                    .font(.title)
                Text("Princess Keeker Poopoo Babies Girl")
                Text("Rose")
                Text("Beekers")
                Text("Littlefoot")
            }
        }
        .edgesIgnoringSafeArea(.all)
    }
}
#Preview {
    AboutTab()
}
