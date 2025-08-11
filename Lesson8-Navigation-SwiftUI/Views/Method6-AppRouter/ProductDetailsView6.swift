//
//  ProductDetailsView6.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 11/08/25.
//

import SwiftUI

struct ProductDetailsView6: View {
    
    @EnvironmentObject var navRouter: NavRouter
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
            Button {
                navRouter.push(.orderSuccessful)
            } label: {
                Text("Place order!")
            }

            Spacer()
        }
    }
}
//
//#Preview {
//    ProductDetailsView6()
//}
