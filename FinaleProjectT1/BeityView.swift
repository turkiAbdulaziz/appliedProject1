import SwiftUI

struct BeityView: View {
    @ObservedObject var viewModel: HomeViewModel
    @State private var path: [BeityRoute] = []
    @State private var searchText = "" // Tracks what the user is searching for

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color.beitySand.ignoresSafeArea() //

                VStack(spacing: 0) {
                    headerSection //
                    
                    ScrollView {
                        VStack(alignment: .trailing, spacing: 25) {
                            
                            // 1. Integrated Search Bar
                            searchBarSection
                            
                            // 2. Integrated Promo Banner
                            promoBannerSection
                            
                            // 3. Kitchens Section
                            VStack(alignment: .trailing, spacing: 10) {
                                Text("مطابخ مميزة")
                                    .font(.title2.bold())
                                    .foregroundStyle(Color.beityBrown)
                                    .padding(.horizontal)
                                
                                featuredKitchensRow
                            }
                        }
                        .padding(.vertical)
                        // Replace lines 25-35 in your screenshot with this:
                        VStack(alignment: .trailing, spacing: 20) {
                            
                            // 3. Horizontal Section (Keep this)
                            VStack(alignment: .trailing, spacing: 10) {
                                Text("مطابخ مميزة")
                                    .font(.title2.bold())
                                    .foregroundStyle(Color.beityBrown)
                                    .padding(.horizontal)
                                
                                featuredKitchensRow
                            }

                            // 4. NEW: Vertical List (The HungerStation Vibe)
                            VStack(alignment: .trailing, spacing: 15) {
                                Text("جميع المطابخ")
                                    .font(.title2.bold())
                                    .foregroundStyle(Color.beityBrown)
                                    .padding(.horizontal)
                                
                                LazyVStack(spacing: 0) {
                                    ForEach(viewModel.featuredSellers) { seller in
                                        NavigationLink(value: BeityRoute.kitchen(seller)) {
                                            VerticalRestaurantRow(seller: seller)
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                }
                            }
                        }
                        .padding(.bottom)
                    }
                    
                }
            }
            .navigationDestination(for: BeityRoute.self) { route in
                switch route {
                case .kitchen(let seller):
                    // PASS THE VIEWMODEL HERE TOO
                    KitchenDetailView(seller: seller, viewModel: viewModel)
                    
                case .dish(let dish):
                    Text(dish.name)
                    
                default: // <--- Add this to catch any other cases
                    EmptyView()
                }
            }
        }
    }
}

private extension BeityView {
    
    // MARK: - Search Bar
    var searchBarSection: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color.beityBrown.opacity(0.6))
            
            TextField("ابحث عن أكلة بيت...", text: $searchText) // Connected to State
                .multilineTextAlignment(.trailing)
                .foregroundStyle(Color.beityBrown)
            
            if !searchText.isEmpty {
                Button(action: { searchText = "" }) { // Function to clear search
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(Color.gray.opacity(0.5))
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white)
                .shadow(color: Color.beityCardShadow, radius: 5, x: 0, y: 2)
        )
        .padding(.horizontal)
    }

    // MARK: - Promo Banner
    var promoBannerSection: some View {
        Button(action: {
            // Function: What happens when they click the discount?
            print("Discount Applied or Navigation to Offers")
        }) {
            ZStack(alignment: .trailing) {
                RoundedRectangle(cornerRadius: BeityTheme.cornerRadius)
                    .fill(
                        LinearGradient(
                            colors: [Color.beityGold, Color.beityGold.opacity(0.8)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 140)
                    .shadow(color: Color.beityGold.opacity(0.3), radius: 10, x: 0, y: 5)
                
                VStack(alignment: .trailing, spacing: 5) {
                    Text("طعم البيت، لعندك")
                        .font(.title3.bold())
                        .foregroundStyle(Color.beityBrown)
                    
                    Text("اطلب الآن من أسر منتجة موثوقة")
                        .font(.caption)
                        .foregroundStyle(Color.beityBrown.opacity(0.8))
                    
                    Text("خصم ٢٠٪")
                        .font(.headline)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 5)
                        .background(Color.beityBrown)
                        .foregroundStyle(.white)
                        .cornerRadius(8)
                }
                .padding(25)
            }
        }
        .buttonStyle(PlainButtonStyle()) // Prevents the whole banner from turning blue
        .padding(.horizontal)
    }
    
    
    
    // MARK: - Header
    var headerSection: some View {
        HStack {
            Image(systemName: "line.3.horizontal") // Menu icon
                .font(.title3)
            
            Spacer()
            
            Text("بـيـتـي")
                .font(.system(size: 24, weight: .black))
                .foregroundStyle(Color.beityBrown)
            
            Spacer()
            
            Image(systemName: "person.circle") // Profile icon
                .font(.title3)
        }
        .padding()
        .foregroundStyle(Color.beityBrown)
        .background(Color.beitySand)
    }

    

    // Helper for footer buttons
    func footerTabItem(icon: String, label: String, isActive: Bool = false) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
            Text(label)
                .font(.system(size: 10, weight: .medium))
        }
        .foregroundStyle(isActive ? Color.beityGold : Color.beityBrown.opacity(0.5))
    }
    
    // Move the Row logic here to keep body clean
    var featuredKitchensRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 15) {
                ForEach(viewModel.featuredSellers) { seller in
                    NavigationLink(value: BeityRoute.kitchen(seller)) {
                        KitchenCard(seller: seller)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}
