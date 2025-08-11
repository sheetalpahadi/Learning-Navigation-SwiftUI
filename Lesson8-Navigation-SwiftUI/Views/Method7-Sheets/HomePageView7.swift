//
//  HomePageView7.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 11/08/25.
//

import SwiftUI

struct HomePageView7: View {
    
    @State var isProductDetailsSheetPresented: Bool = false
    @StateObject var viewModel: HomePageViewModel7 = HomePageViewModel7()
    @State var selectedProduct: Product? = nil
    
    var body: some View {
        List {
            ForEach(viewModel.products, id: \.productId) { product in
                Row(product: product)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        selectedProduct = product
                        isProductDetailsSheetPresented = true
                    }
            }
        }
        
        
        //why does this not work
        // -- by the time sheet is opened, selectedProduct might not have been updated
        //fix this using next method - .sheet(item: )
//        .sheet(isPresented: $isProductDetailsSheetPresented, onDismiss: {
//            selectedProduct = nil
//        }) {
//            if let selectedProduct = selectedProduct {
//                ProductDetailsView7(product: selectedProduct)
//            }
//        }
//        .presentationDetents([.medium])

        //Understand the syntax of this
        .sheet(item: $selectedProduct) {
            //dismiss
        } content: { selectedProduct in
            ProductDetailsView7(product: selectedProduct)
        }
    }
}

class HomePageViewModel7: ObservableObject {
    @Published var products: [Product] = [
        Product(productId: 1, productName: "Milk", productCount: 2),
        Product(productId: 2, productName: "Apples", productCount: 5),
        Product(productId: 3, productName: "Biscuits", productCount: 0)
    ]
}

#Preview {
    HomePageView7()
}
