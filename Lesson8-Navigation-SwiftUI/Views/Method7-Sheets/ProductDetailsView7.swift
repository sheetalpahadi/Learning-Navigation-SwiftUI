//
//  ProductDetailsView7.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 11/08/25.
//

import SwiftUI

struct ProductDetailsView7: View {
    
    @ObservedObject var product: Product
    @State var isOrderPlacedSheetShown: Bool = false
    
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
                isOrderPlacedSheetShown.toggle()
            } label: {
                Text("Place order!")
            }
            Spacer()
        }
        .sheet(isPresented: $isOrderPlacedSheetShown) {
            OrderPlacedView()
        }
    }
}

//#Preview {
//    ProductDetailsView7()
//}
