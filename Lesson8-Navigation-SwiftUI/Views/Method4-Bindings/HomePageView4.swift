//
//  HomePageView4.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 09/08/25.
//

import SwiftUI

//This code doesn't work as intended
//This method not needed if Product is class based
//As no use of binding here, changes will automatically reflect is product is being observed in the view
//component that is using it.

//A @Binding does not automatically observe the object for changes — it only observes when the binding changes to a new object reference.
//If the Product itself changes its @Published properties, @Binding won’t trigger an update unless the binding is also an @ObservedObject.
//However, if a binding holds a  value-type, any change in the prooperty of the array of value type, will trigger a change and let the binding know that it has changed and hence will trigger updates.

struct HomePageView4: View {
    
    @StateObject var viewModel: HomePageViewModel4 = HomePageViewModel4()
    
    var body: some View {
        VStack(spacing: 16) {
            NavigationView {
                List {
                    ForEach($viewModel.products) { $product in
                        NavigationLink(destination: ProductDetailsView4(product: $product), label: {
                           Row(product: product)
                        })
                    }
                }
            }
        }
    }
}

class HomePageViewModel4: ObservableObject {
    @Published var products: [Product] = [
        Product(productId: 1, productName: "Milk", productCount: 2),
        Product(productId: 2, productName: "Apples", productCount: 5),
        Product(productId: 3, productName: "Biscuits", productCount: 0)
    ]
}

#Preview {
    HomePageView4()
}
