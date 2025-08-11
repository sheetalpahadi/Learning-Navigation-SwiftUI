//
//  Product.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 08/08/25.
//

import Foundation

//class Product: Hashable, ObservableObject {
//    static func == (lhs: Product, rhs: Product) -> Bool {
//        lhs.productId == rhs.productId
//    }
//    
//    @Published var productId: Int
//    @Published var productName: String
//    @Published var productCount: Int
//    
//    init(productId: Int, productName: String, productCount: Int) {
//        self.productId = productId
//        self.productName = productName
//        self.productCount = productCount
//    }
//    
//    func hash(into hasher: inout Hasher) {
//        hasher.combine(productId)
//    }    
//}

//Method 4
class Product: Hashable, ObservableObject, Identifiable {
    static func == (lhs: Product, rhs: Product) -> Bool {
        lhs.productId == rhs.productId
    }
    
    @Published var productId: Int
    @Published var productName: String
    @Published var productCount: Int
    
    init(productId: Int, productName: String, productCount: Int) {
        self.productId = productId
        self.productName = productName
        self.productCount = productCount
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(productId)
    }
    
    var id: Int {
        return self.productId
    }
}
