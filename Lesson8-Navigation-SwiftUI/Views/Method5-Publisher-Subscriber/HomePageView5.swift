//
//  HomePageView5.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 10/08/25.
//

import SwiftUI
import Combine

struct HomePageView5: View {
    
    @StateObject var viewModel: HomePageViewModel5 = HomePageViewModel5()
    
    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.products, id: \.productId) { product in
                    NavigationLink(destination: ProductDetailsView5(product: product), label: {
                        HStack(spacing: 16) {
                            Text("\(product.productId)")
                            Text(product.productName)
                            Text("\(product.productCount)")
                        }
                        .padding(.all, 8)
                    })
                }
            }
        }
    }
}

class HomePageViewModel5: ObservableObject {
    @Published var products: [Product] = [
        Product(productId: 1, productName: "Milk", productCount: 2),
        Product(productId: 2, productName: "Apples", productCount: 5),
        Product(productId: 3, productName: "Biscuits", productCount: 0)
    ]
    
    private var cancellables: Set<AnyCancellable> = []
    
    init() {
        subscribeToChanges()
    }
    
    func subscribeToChanges() {
        for product in products {
            product.objectWillChange
                .sink { [weak self] newProduct in
                    self?.objectWillChange.send()
                }
                .store(in: &cancellables)
        }
    }
}

#Preview {
    HomePageView5()
}
