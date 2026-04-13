import SwiftUI

struct KitchenCard: View {
    let seller: Seller
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            // 1. The Image/Logo Placeholder
            RoundedRectangle(cornerRadius: BeityTheme.cornerRadius)
                .fill(Color.white)
                .frame(width: 150, height: 100)
                // Using the specific shadow color from our theme
                .shadow(color: Color.beityCardShadow, radius: 5, x: 0, y: 3)
                .overlay(
                    Image(systemName: "hand.bag.fill") // Temporary icon
                        .foregroundStyle(Color.beityGold.opacity(0.4))
                )
            
            // 2. Kitchen Name with Brand Brown
            Text(seller.name)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(Color.beityBrown)
            
            // 3. Specialty with Secondary Theme Color
            Text(seller.specialty)
                .font(.system(size: 12))
                .foregroundStyle(Color.beitySecondaryText)
                .lineLimit(1)
            
            // 4. Rating Badge (Adds the extra "Soul")
            HStack(spacing: 4) {
                Text("\(seller.rating, specifier: "%.1f")")
                    .font(.caption2.bold())
                    .foregroundStyle(Color.beityBrown)
                Image(systemName: "star.fill")
                    .font(.system(size: 10))
                    .foregroundStyle(Color.beityGold)
            }
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(Color.beityGold.opacity(0.15))
            .cornerRadius(5)
        }
        .padding(12)
        // This background helps the card "float" on the Sand background
        .background(
            RoundedRectangle(cornerRadius: BeityTheme.cornerRadius + 5)
                .fill(Color.white.opacity(0.5))
        )
    }
}
