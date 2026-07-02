//
//  ContentView.swift
//  Playing in Swift
//
//  Created by Erin Albright Poulsen on 6/9/26.
//

import SwiftUI
import AVKit


struct HomeView: View {
    @State var showingPopup = false
    var body: some View {
        
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.orange, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                
                VStack {
                    Spacer()
                    Text("Rosemary")
                        .font(.custom("SuperChiby", size: 65))
                        .bold()
                        .foregroundColor(Color.white)
                    Image("Rose")
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 50))
                        .padding()
                        .popup(isPresented: $showingPopup) {
                            ZStack {
    
                                Text("💕")
                                    .font(.custom("SuperChiby", size: 65))
                                    .frame(width: 200, height: 200)
                                
                                
                            }
                        }
                    Spacer()
                    NavigationLink(destination: VideoPlayerView()) {
                        Image(systemName: "play.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 70)
                            .tint(Color.white)
                    }
                    Spacer()
                    HStack{
                        NavigationLink("About") {
                            AboutTab()
                        }
                        .buttonStyle(.borderedProminent)
                        .padding()
                        .font(.custom("SuperChiby", size: 25))
                        .tint(Color.pink)
                        
                        
                        Button("Pet Me"){
                            showingPopup = true
                        }
                        .buttonStyle(.borderedProminent)
                        .padding()
                        .font(.custom("SuperChiby", size: 25))
                        .tint(Color.pink)
                        
                        
                        NavigationLink("Gallery") {
                            Gallery()
                        }
                        .buttonStyle(.borderedProminent)
                        .padding()
                        .font(.custom("SuperChiby", size: 25))
                        .tint(Color.pink)
                    }
                    .padding(.bottom)
                }
            }
            .edgesIgnoringSafeArea(.all)
        }
    }
}

#Preview {
    HomeView()
}
