//
//  ProfileView.swift
//  FinaleProjectT1
//
//  Created by Turki on 07/04/2026.
//

import SwiftUI

struct ProfileView: View {
    @ObservedObject var viewModel: HomeViewModel
    var body: some View {
        ZStack {
            Color.beitySand.ignoresSafeArea() //
            
            VStack {
                // Profile Header
                VStack(spacing: 15) {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .foregroundStyle(Color.beityGold)
                    
                    Text("عبدالله خالد") // User data
                        .font(.title2.bold())
                        .foregroundStyle(Color.beityBrown)
                }
                .padding(.top, 40)
                
                // Settings List
                List {
                    Section {
                        profileRow(icon: "mappin.and.ellipse", title: "عناوين التوصيل")
                        profileRow(icon: "creditcard", title: "طرق الدفع")
                        profileRow(icon: "bell", title: "التنبيهات")
                    }
                    
                    Section {
                        profileRow(icon: "questionmark.circle", title: "مركز المساعدة")
                        profileRow(icon: "rectangle.portrait.and.arrow.right", title: "تسجيل الخروج", isDestructive: true)
                    }
                    Section(header: Text("إعدادات الحساب").font(.caption)) {
                        Toggle(isOn: $viewModel.isSellerMode) {
                            HStack {
                                Text("التحويل إلى وضع البائع")
                                    .foregroundStyle(Color.beityBrown)
                                Image(systemName: "shop.fill")
                                    .foregroundStyle(Color.beityGold)
                            }
                        }
                        .tint(.beityGold)
                    }
                }
                .scrollContentBackground(.hidden) // Shows the sand background
            }
        }
    }
    
    func profileRow(icon: String, title: String, isDestructive: Bool = false) -> some View {
        HStack {
            Image(systemName: "chevron.left")
                .font(.caption)
                .foregroundStyle(.gray)
            Spacer()
            Text(title)
                .foregroundStyle(isDestructive ? .red : Color.beityBrown)
            Image(systemName: icon)
                .foregroundStyle(isDestructive ? .red : Color.beityGold)
                .frame(width: 25)
        }
    }
}
