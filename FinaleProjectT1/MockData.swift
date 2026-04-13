//
//  MockData.swift
//  FinaleProjectT1
//
//  Created by Turki on 11/04/2026.
//

import Foundation

struct MockData {
    // Shared Products
    static let dishes: [Products] = [
        Products(name: "جريش لحم", description: "جريش شعبي مطبوخ بالسمن البري", price: 55.0, imageName: "jareesh", category: .traditional),
        Products(name: "كعك تمر", description: "كعك تمر القصيم الفاخر", price: 30.0, imageName: "dates", category: .sweets),
        Products(name: "كليجا بيتي", description: "كليجا القصيم الأصلية بدبس التمر", price: 45.0, imageName: "kleja", category: .traditional),
        Products(name: "ورق عنب حامض", description: "ورق عنب بدبس الرمان والليمون", price: 40.0, imageName: "grape_leaves", category: .traditional),
        Products(name: "مجبوس دجاج", description: "مجبوس كويتي على الطريقة الأصلية", price: 50.0, imageName: "majboos", category: .kabsa)
    ]
    
    // Multiple Kitchens
    static let sellers: [Seller] = [
        Seller(name: "مطبخ أم راشد", rating: 4.9, logoName: "k1", specialty: "أشهى الكبسات والولائم", location: "بريدة", menu: [dishes[0], dishes[4]]),
        Seller(name: "حلويات النخيل", rating: 4.7, logoName: "k2", specialty: "معمول وكليجا طازجة", location: "عنيزة", menu: [dishes[1], dishes[2]]),
        Seller(name: "نكهة البيت", rating: 4.8, logoName: "k3", specialty: "أطباق شعبية ومقبلات", location: "البكيرية", menu: [dishes[3]]),
        Seller(name: "فرن الجدة", rating: 4.6, logoName: "k4", specialty: "خبز منزلي ومعجنات", location: "الرس", menu: [dishes[1]]),
        Seller(name: "مطبخ الضيافة", rating: 4.5, logoName: "k5", specialty: "رز بخاري وشعبيات", location: "بريدة", menu: [dishes[0]])
    ]
    
    static let drivers: [Driver] = [
        Driver(name: "صالح العبدالله", phoneNumber: "0501111111", vehicleInfo: "تويوتا هايلوكس", rating: 4.8, isAvailable: true),
        Driver(name: "خالد محمد", phoneNumber: "0502222222", vehicleInfo: "نيسان صني", rating: 4.9, isAvailable: true)
    ]
}
