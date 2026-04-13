//
//  HomeView.swift
//  FinaleProjectT1
//
//  Created by Turki on 07/04/2026.
//

import SwiftUI

struct HomeView: View {
    @StateObject var viewModel = HomeViewModel()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .trailing) {
                Text("مطابخ مميزة")
                    .font(.headline)
                
                // We loop through the data inside the ViewModel
                ForEach(viewModel.featuredSellers) { seller in
                    KitchenCard(seller: seller)
                }
            }
        }
    }
}
