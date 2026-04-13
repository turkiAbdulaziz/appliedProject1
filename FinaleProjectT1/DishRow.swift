//
//  DishRow.swift
//  FinaleProjectT1
//
//  Created by Turki on 11/04/2026.
//
import SwiftUI
struct DishRow: View {
    let dish: Products
    @ObservedObject var viewModel: HomeViewModel
    
    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            
            // 1. Image & Plus Button
            ZStack(alignment: .bottomTrailing) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white)
                    .frame(width: 100, height: 100)
                    .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                    .overlay(
                        Image(systemName: "fork.knife")
                            .foregroundStyle(Color.beityGold.opacity(0.3))
                    )
                
                Button(action: {
                    // Fixed: 'spring()' should be lowercase
                    withAnimation(.spring()) {
                        viewModel.addToCart(dish: dish)
                    }
                }) {
                    Image(systemName: "plus")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(Color.beityBrown)
                        .padding(8)
                        .background(Color.white)
                        .clipShape(Circle())
                        .shadow(radius: 2)
                }
                .offset(x: 5, y: 5)
            }
            
            // 2. Info Section
            VStack(alignment: .trailing, spacing: 6) {
                Text(dish.name)
                    .font(.headline)
                    .foregroundStyle(Color.beityBrown)
                
                Text(dish.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.trailing)
                
                Spacer()
                
                Text("\(dish.price, specifier: "%.2f") ر.س")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color.beityBrown)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding() // Padding inside the row
        .background(Color.white.opacity(0.5))
        .cornerRadius(15)
        .padding(.horizontal) // Padding outside the row
    }
}
