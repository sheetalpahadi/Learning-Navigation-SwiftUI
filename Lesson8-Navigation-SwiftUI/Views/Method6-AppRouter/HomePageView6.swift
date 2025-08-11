//
//  HomePageView6.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 10/08/25.
//

import SwiftUI

struct HomePageView6: View {
    @EnvironmentObject var navRouter: NavRouter
    @StateObject var viewModel: HomePageViewModel6 = HomePageViewModel6()
    
    var body: some View {
        List {
            ForEach(viewModel.products, id: \.productId) { product in
                Row(product: product)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        navRouter.push(.productDetailsView(product: product))
                    }
            }
        }
    }
}

class HomePageViewModel6: ObservableObject {
    @Published var products: [Product] = [
        Product(productId: 1, productName: "Milk", productCount: 2),
        Product(productId: 2, productName: "Apples", productCount: 5),
        Product(productId: 3, productName: "Biscuits", productCount: 0)
    ]
}

#Preview {
    HomePageView()
}
