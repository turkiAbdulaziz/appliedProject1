//
//  KitchenDetailView.swift
//  FinaleProjectT1
//
//  Created by Turki on 07/04/2026.
//

import SwiftUI

struct KitchenDetailView: View {
    let seller: Seller
    @ObservedObject var viewModel: HomeViewModel
    @State private var selectedCategory = "الكل"

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // 1. Hero Image Area
                ZStack(alignment: .bottom) {
                    Image(systemName: "photo") // Replace with seller.image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 250)
                        .clipped()
                    
                    // The "White Card" Info Overlay
                    VStack(alignment: .center, spacing: 8) {
                        Text(seller.name)
                            .font(.title2.bold())
                        Text(seller.specialty)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        
                        HStack(spacing: 20) {
                            infoLabel(title: "١٥ ر.س", sub: "الأدنى")
                            infoLabel(title: "٣٠-٤٥", sub: "دقيقة")
                            infoLabel(title: "١٧ ر.س", sub: "التوصيل")
                        }
                        .padding(.top, 5)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .cornerRadius(15)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                    .offset(y: 50) // Makes it "pop" over the image
                }
                
                // 2. The Sliding Category Bar (Pinned)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 20) {
                        ForEach(Category.allCases, id: \.self) { cat in
                            Button(action: { selectedCategory = cat.rawValue }) {
                                Text(cat.rawValue)
                                    .font(.headline)
                                    .foregroundStyle(selectedCategory == cat.rawValue ? Color.beityBrown : .gray)
                                    .padding(.bottom, 5)
                                    .overlay(
                                        Rectangle()
                                            .frame(height: 2)
                                            .offset(y: 10)
                                            .foregroundStyle(selectedCategory == cat.rawValue ? Color.beityBrown : .clear)
                                    )
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.top, 70) // Adjust for the offset card
                .padding(.bottom, 20)
                
                // 3. The Vertical Product List
                LazyVStack(alignment: .trailing, spacing: 15) {
                                    Text("المنيو")
                                        .font(.title3.bold())
                                        .padding(.horizontal)

                                    ForEach(seller.menu) { dish in
                                        // PASS THE VIEWMODEL HERE
                                        DishRow(dish: dish, viewModel: viewModel)
                                    }
                }
            }
        }
        .ignoresSafeArea(edges: .top)
    }
    
    // Helper for the small info bits
    func infoLabel(title: String, sub: String) -> some View {
        VStack {
            Text(title).font(.subheadline.bold())
            Text(sub).font(.caption2).foregroundStyle(.secondary)
        }
    }
}
