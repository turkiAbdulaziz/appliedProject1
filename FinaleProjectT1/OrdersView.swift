//
//  OrdersView.swift
//  FinaleProjectT1
//
//  Created by Turki on 07/04/2026.
//

import SwiftUI

struct OrdersView: View {
    @ObservedObject var viewModel: HomeViewModel // Connect to the "Database"

    var body: some View {
        ZStack {
            Color.beitySand.ignoresSafeArea()
            
            VStack(alignment: .trailing) {
                Text("طلباتي")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color.beityBrown)
                    .padding()
                
                ScrollView {
                    if viewModel.orders.isEmpty {
                        Text("لا يوجد طلبات حالياً")
                            .foregroundStyle(.secondary)
                            .padding(.top, 50)
                    } else {
                        ForEach(viewModel.orders) { order in
                            VStack(alignment: .trailing, spacing: 12) {
                                HStack {
                                    // Status Badge from Database
                                    Text(order.status.rawValue)
                                        .font(.caption.bold())
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color.beityGold.opacity(0.2))
                                        .foregroundStyle(Color.beityBrown)
                                        .cornerRadius(5)
                                    Spacer()
                                    Text("ID: \(order.id.uuidString.prefix(6))")
                                        .font(.caption)
                                        .foregroundStyle(.gray)
                                }
                                
                                Text(order.seller.name)
                                    .font(.headline)
                                    .foregroundStyle(Color.beityBrown)
                                
                                // Show items in the order
                                ForEach(order.items) { item in
                                    Text("• \(item.name)")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                                
                                Divider()
                                
                                if let driver = order.driver {
                                    HStack {
                                        Text(driver.name)
                                        Image(systemName: "shippingbox.fill")
                                    }
                                    .font(.caption)
                                    .foregroundStyle(Color.beityGold)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(15)
                            .shadow(color: Color.beityCardShadow, radius: 5)
                            .padding(.horizontal)
                        }
                    }
                }
            }
        }
    }
}
