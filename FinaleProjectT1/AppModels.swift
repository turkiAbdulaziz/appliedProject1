//
//  AppModels.swift
//  FinaleProjectT1
//
//  Created by Turki on 07/04/2026.
//
import SwiftUI
import Foundation

// MARK: - Core Blueprints
struct Products : Identifiable, Hashable {
    let id = UUID()
    var name : String
    var description: String
    var price : Double
    var imageName : String
    var category : Category
}

struct Seller : Identifiable, Hashable {
    let id = UUID()
    var name: String
    var rating: Double
    var logoName: String
    var specialty: String
    var location: String
    var menu: [Products]
}

// MARK: - New Database Entities
struct Driver: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var phoneNumber: String
    var vehicleInfo: String
    var rating: Double
    var isAvailable: Bool
}

struct Customer: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var email: String
    var address: String
}

// MARK: - The Transaction (Order)
struct Order: Identifiable, Hashable {
    let id = UUID()
    var customer: Customer
    var seller: Seller
    var items: [Products]
    var totalPrice: Double
    var status: OrderStatus
    var driver: Driver? // Optional 
    var timestamp: Date
}

// MARK: - Enums & Routes
enum Category: String, CaseIterable {
    case sweets = "حلويات"
    case kabsa = "كبسات"
    case traditional = "شعبيات"
}

enum OrderStatus: String, CaseIterable {
    case pending = "قيد الانتظار"
    case preparing = "جاري التحضير"
    case delivering = "مع المندوب"
    case completed = "تم التوصيل"
}

enum BeityRoute: Hashable {
    case kitchen(Seller)
    case dish(Products)
    case orderDetail(Order) // Added for the OrdersView
}
