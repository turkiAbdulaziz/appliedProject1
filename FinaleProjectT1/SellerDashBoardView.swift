//
//  SellerDashBoardView.swift
//  FinaleProjectT1
//
//  Created by Turki on 13/04/2026.
//

import SwiftUI

struct SellerDashboardView: View {
    @ObservedObject var viewModel: HomeViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.beitySand.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .trailing, spacing: 25) {
                        headerSection
                        
                        // 1. Stats Summary
                        HStack(spacing: 15) {
                            statCard(title: "طلبات نشطة", value: "\(viewModel.orders.count)", color: .beityGold)
                            statCard(title: "مبيعات اليوم", value: "٤٥٠ ر.س", color: .beityBrown)
                        }
                        .padding(.horizontal)
                        
                        // 2. Active Orders Section
                        VStack(alignment: .trailing, spacing: 15) {
                            Text("الطلبات الحالية")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ForEach(viewModel.orders) { order in
                                SellerOrderRow(order: order)
                            }
                        }
                        
                        // 3. Menu Management
                        VStack(alignment: .trailing, spacing: 15) {
                            Text("إدارة المنيو")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ForEach(MockData.dishes) { dish in
                                SellerDishRow(dish: dish)
                            }
                        }
                    }
                    .padding(.bottom, 100)
                }
            }
            .navigationTitle("لوحة التحكم")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    var headerSection: some View {
        HStack {
            VStack(alignment: .trailing) {
                Text("مرحباً، أم راشد")
                    .font(.title2.bold())
                Text("متجرك مفتوح الآن")
                    .font(.caption)
                    .foregroundStyle(.green)
            }
            
            Spacer()
            Circle()
                .fill(Color.beityGold)
                .frame(width: 50, height: 50)
                .overlay(Image(systemName: "shop.fill").foregroundStyle(.white))
        }
        .padding()
    }
    func statCard(title: String, value: String, color: Color) -> some View {
        VStack(alignment: .trailing, spacing: 5) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.title2.bold())
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
struct SellerOrderRow: View {
    var order: Order
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 10) {
            HStack {
                Text(order.status.rawValue)
                    .font(.caption.bold())
                    .padding(6)
                    .background(Color.beityGold.opacity(0.2))
                    .cornerRadius(5)
                
                Spacer()
                
                Text("#\(order.id.uuidString.prefix(5))")
                    .font(.caption)
                    .monospaced()
            }
            
            Text(order.customer.name)
                .font(.headline)
            HStack {
                Button("تجهيز") { /* Logic to update status */ }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                
                Button("إلغاء") { /* Logic */ }
                    .buttonStyle(.bordered)
                    .tint(.red)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .padding(.horizontal)
    }
}
struct SellerDishRow: View {
    let dish: Products
    @State private var isAvailable: Bool = true // Local state for the toggle
    
    var body: some View {
        HStack {
            // Toggle for availability (Soul of the seller panel)
            Toggle("", isOn: $isAvailable)
                .labelsHidden()
                .tint(.beityGold)
            
            Spacer()
            
            VStack(alignment: .trailing) {
                Text(dish.name)
                    .font(.headline)
                Text("\(dish.price, specifier: "%.2f") ر.س")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            // Small icon for the dish
            Image(systemName: "fork.knife.circle.fill")
                .resizable()
                .frame(width: 40, height: 40)
                .foregroundStyle(isAvailable ? Color.beityGold : .gray.opacity(0.3))
                .padding(.leading, 8)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .padding(.horizontal)
        .opacity(isAvailable ? 1.0 : 0.6) // Dims the row if "Sold Out"
    }
}
