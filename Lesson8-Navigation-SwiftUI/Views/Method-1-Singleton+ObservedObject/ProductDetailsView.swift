//
//  ProductDetailsView.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 07/08/25.
//

import SwiftUI

struct ProductDetailsView: View {
    
    @ObservedObject var product: Product
    // Product being a struct, means when an internal variable is mutated, the whole instance is also mutated and hence, I can monitor state changes.
    //Else, if I would have used, I would have to use Published property wrapper in the internal variable, to monitor state changes. This is because the variable actually holds the reference
    @ObservedObject var productManager = ProductManager.shared
    
    var body: some View {
        VStack {
            Spacer()
            Text("\(product.productName)")
            HStack(spacing: 16) {
                Button(action: {
                    decrementCount()
                }, label: {
                    Text("-")
                })
                Text("\(product.productCount)")
                Button(action: {
                    incrementCount()
                }, label: {
                    Text("+")
                })
            }
            NavigationLink(destination: OrderPlacedView(), label: {
                Text("Buy Now!")
            })
            Spacer()

        }
    }
    
    func decrementCount() {
        if var productToDecrement = productManager.products.first(where: { product in
            product.productId == self.product.productId
        }) {
//            product.productCount = product.productCount - 1
            //this is local
            productToDecrement.productCount = productToDecrement.productCount - 1
        }
    }
    func incrementCount() {
        if var productToDecrement = productManager.products.first(where: { product in
            product.productId == self.product.productId
        }) {
//            product.productCount = product.productCount + 1
            productToDecrement.productCount = productToDecrement.productCount + 1
        }
    }
}

//#Preview {
//    ProductDetailsView()
//}
