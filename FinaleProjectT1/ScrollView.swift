//
//  ScrollView.swift
//  FinaleProjectT1
//
//  Created by Turki on 11/04/2026.
//
import SwiftUI
struct VerticalRestaurantRow: View {
    let seller: Seller
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            // 1. Large Cover Image Area
            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.white)
                    .frame(height: 180)
                    .shadow(color: Color.beityCardShadow, radius: 8, x: 0, y: 4)
                
                // Placeholder for the "Home Made" food image
                Image(systemName: "fork.knife")
                    .font(.system(size: 40))
                    .foregroundStyle(Color.beityGold.opacity(0.3))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                // Delivery Time Badge (HungerStation Style)
                HStack(spacing: 4) {
                    Text("٣٠-٤٥ دقيقة")
                        .font(.caption2.bold())
                    Image(systemName: "clock")
                        .font(.system(size: 10))
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.white)
                .cornerRadius(8)
                .padding(12)
            }
            
            // 2. Info Section
            VStack(alignment: .trailing, spacing: 4) {
                HStack {
                    // Rating Badge
                    HStack(spacing: 2) {
                        Text("\(seller.rating, specifier: "%.1f")")
                            .font(.caption.bold())
                        Image(systemName: "star.fill")
                            .font(.system(size: 10))
                    }
                    .foregroundStyle(Color.beityGold)
                    
                    Spacer()
                    
                    Text(seller.name)
                        .font(.headline)
                        .foregroundStyle(Color.beityBrown)
                }
                
                Text(seller.specialty)
                    .font(.caption)
                    .foregroundStyle(Color.beitySecondaryText)
                
                HStack(spacing: 15) {
                    Label("توصيل ٢٠ ر.س", systemImage: "bicycle")
                    Label(seller.location, systemImage: "mappin.and.ellipse")
                }
                .font(.system(size: 10))
                .foregroundStyle(.gray)
                .padding(.top, 4)
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 4)
        }
        .padding(.horizontal)
        .padding(.bottom, 20)
    }
}
