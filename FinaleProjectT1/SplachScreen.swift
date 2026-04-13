//
//  SplachScreen.swift
//  FinaleProjectT1
//
//  Created by Turki on 11/04/2026.
//

import SwiftUI

struct SplashScreen: View {
    @State private var isActive = false
    @State private var size = 0.8
    @State private var opacity = 0.5
    
    var body: some View {
        if isActive {
            ContentView() // Goes to your main app after loading
        } else {
            ZStack {
                Color.beitySand.ignoresSafeArea()
                
                VStack {
                    VStack(spacing: 20) {
                        // Your App Identity
                        Image(systemName: "house.lodge.fill")
                            .font(.system(size: 80))
                            .foregroundStyle(Color.beityGold)
                        
                        Text("بـيـتـي")
                            .font(.custom("Marker Felt", size: 45))
                            .foregroundStyle(Color.beityBrown)
                        
                        Text("صنع بحب")
                            .font(.headline)
                            .italic()
                            .foregroundStyle(Color.beityBrown.opacity(0.6))
                    }
                    .scaleEffect(size)
                    .opacity(opacity)
                    .onAppear {
                        // Smooth "Pop" Animation
                        withAnimation(.easeIn(duration: 1.2)) {
                            self.size = 0.9
                            self.opacity = 1.0
                        }
                    }
                }
            }
            .onAppear {
                // Wait 2.5 seconds, then switch to the app
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}
