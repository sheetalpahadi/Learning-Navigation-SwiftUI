//
//  ProductDetailsView5.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 10/08/25.
//

import SwiftUI

struct ProductDetailsView5: View {
    
    @ObservedObject var product: Product
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Text(product.productName)
            HStack(spacing: 16) {
                Button {
                    product.productCount = product.productCount - 1
                } label: {
                    Text("-")
                }
                Text("\(product.productCount)")
                Button {
                    product.productCount = product.productCount + 1
                } label: {
                    Text("+")
                }
            }
            Spacer()
        }
    }
}
//
//#Preview {
//    ProductDetailsView5()
//}
