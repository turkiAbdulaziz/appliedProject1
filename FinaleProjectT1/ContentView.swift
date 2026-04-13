import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 2
    @StateObject var viewModel = HomeViewModel()

    var body: some View {
        VStack(spacing: 0) {
            if viewModel.isSellerMode {
                SellerDashboardView(viewModel: viewModel)
            } else {
                // We use a ZStack here so the FAB can float on top of the content
                ZStack(alignment: .bottom) {
                    VStack(spacing: 0) {
                        // 1. The Dynamic Content Area
                        ZStack {
                            if selectedTab == 0 {
                                ProfileView(viewModel: viewModel)
                            } else if selectedTab == 1 {
                                OrdersView(viewModel: viewModel)
                            } else {
                                BeityView(viewModel: viewModel)
                            }
                        }
                        .frame(maxHeight: .infinity)

                        // 2. The Functional Footer
                        customFooter
                    }

                    // 3. THE FAB CART BUTTON
                    if !viewModel.cart.isEmpty {
                        cartFloatingButton
                    }
                }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .ignoresSafeArea(.keyboard)
    }

    // MARK: - Cart FAB Component
    var cartFloatingButton: some View {
        Button(action: {
            // This will open the checkout later
        }) {
            HStack(spacing: 12) {
                Text("\(viewModel.cartTotal, specifier: "%.2f") ر.س")
                    .font(.headline)
                
                Spacer()
                
                Text("عرض السلة")
                    .font(.headline)
                
                // Item Count Badge
                Text("\(viewModel.cart.count)")
                    .font(.caption.bold())
                    .padding(6)
                    .background(Color.white.opacity(0.2))
                    .clipShape(Circle())
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 25)
            .frame(height: 60)
            .background(
                Capsule()
                    .fill(Color.beityBrown)
                    .shadow(color: Color.black.opacity(0.2), radius: 10, y: 5)
            )
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 100) // Sits safely above the footer
        .transition(.move(edge: .bottom).combined(with: .opacity))
    }

    // MARK: - Footer (Existing)
    var customFooter: some View {
        HStack {
            Spacer()
            footerTabItem(index: 0, icon: "person", label: "حسابي")
            Spacer()
            footerTabItem(index: 1, icon: "cart", label: "طلباتي")
            Spacer()
            footerTabItem(index: 2, icon: "house.fill", label: "الرئيسية")
            Spacer()
        }
        .padding(.top, 10)
        .padding(.bottom, 30)
        .background(
            Color.white
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -5)
        )
    }

    func footerTabItem(index: Int, icon: String, label: String) -> some View {
        Button(action: { selectedTab = index }) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                Text(label)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundStyle(selectedTab == index ? Color.beityGold : Color.beityBrown.opacity(0.5))
        }
    }
}

// MARK: - Preview Fix
#Preview {
    // Adding the specific color names to the environment ensures the Canvas works
    ContentView()
}
