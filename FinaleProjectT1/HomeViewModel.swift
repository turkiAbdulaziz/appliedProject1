import SwiftUI
import Foundation
import Combine

class HomeViewModel: ObservableObject {
    @Published var featuredSellers: [Seller] = []
    @Published var popularDishes: [Products] = []
    @Published var drivers: [Driver] = []
    @Published var orders: [Order] = []
    @Published var currentUser: Customer?
    @Published var isSellerMode: Bool = false // Toggle between Customer and Seller
    @Published var cart: [Products] = []
    
    
    init() {
        loadInitialData()
    }
    
    func loadInitialData() {
        // 1. Fetch from Mock Database
        self.featuredSellers = MockData.sellers
        self.popularDishes = MockData.dishes
        self.drivers = MockData.drivers
        
        // 2. Setup the User (You)
        self.currentUser = Customer(
            name: "عبدالله خالد",
            email: "turki@example.com",
            address: "حي الريان، بريدة"
        )
        
        // 3. Setup an Active Order to test the UI
        if let user = currentUser, let firstSeller = featuredSellers.first {
            let sampleOrder = Order(
                customer: user,
                seller: firstSeller,
                items: [MockData.dishes[0]],
                totalPrice: 55.0,
                status: .preparing,
                driver: drivers.first,
                timestamp: Date()
            )
            self.orders = [sampleOrder]
        }
    }
    var cartTotal: Double {
            cart.reduce(0) { $0 + $1.price }
        }
        
        func addToCart(dish: Products) {
            cart.append(dish)
        }
        
        func clearCart() {
            cart.removeAll()
        }
    }

