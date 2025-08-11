//
//  ProductDetailsview4.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 09/08/25.
//

import SwiftUI

struct ProductDetailsView4: View {
    
    @Binding var product: Product
    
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

//#Preview {
//    ProductDetailsview4()
//}
