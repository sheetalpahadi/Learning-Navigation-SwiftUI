//
//  ProductManager.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 07/08/25.
//

import Foundation


class ProductManager: ObservableObject {
    
    static var shared: ProductManager = ProductManager()
    private init() {}
    
    @Published var products: [Product] = [
        Product(productId: 1, productName: "Milk", productCount: 2),
        Product(productId: 2, productName: "Apples", productCount: 5),
        Product(productId: 3, productName: "Biscuits", productCount: 0)
    ]
}
