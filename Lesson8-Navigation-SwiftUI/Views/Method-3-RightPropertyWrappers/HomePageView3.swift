//
//  HomePageView3.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 08/08/25.
//

import SwiftUI

////Approach 1 for Method 3. But what if I want to keep this array inside an object, say viewModel object?
//struct HomePageView3: View {
//    
//    @State var products: [Product] = [
//        Product(productId: 1, productName: "Milk", productCount: 2),
//        Product(productId: 2, productName: "Apples", productCount: 5),
//        Product(productId: 3, productName: "Biscuits", productCount: 0)
//    ]
//    
//    var body: some View {
//        NavigationView {
//            List {
//                ForEach(products, id: \.productId) { product in
//                    NavigationLink(destination: ProductDetailsView3(product: product)) {
//                        Row(product: product)
//                    }
//                }
//            }
//            
//        }
//       
//    }
//}

//Approach 2 for Method 3. Keeping products array inside a viewModel object
//This works perfectly fine, but just keep in mind that the Views you want to reflect updates, should observe changes
//For eg- Row() is observing changes in product. But if I would have directly used it, see commented code, it might not work
//because we are not observing product.product count here.
//also changing product count, doesn't change the viewModel.products as it stores array of references. And references don't change on changing values.
//but if the viewModel would have stored only one object(not as an array), any change in the property inside Product, would still cause view model to reflect change as Product publishes the changes of product count.
//see next commented code for reference
//No........ the above logic also doesn't work
//?????? ----- BECAUSE
//You're passing a reference to viewModel.product, but the HomePageView3 view is not observing product directly — it only observes viewModel, and SwiftUI won’t automatically track changes to the nested object (product) unless you explicitly tell it to do so.
//Even though product is an ObservableObject, changes to it won't trigger view updates in HomePageView3 unless you also observe product itself.

struct HomePageView3: View {
    
    @StateObject var viewModel: HomePageViewModel = HomePageViewModel()
    
    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.products, id: \.productId) { product in
                    NavigationLink(destination: ProductDetailsView3(product: product)) {
                        //this doesn't work
                        //Text("product count = \(product.productCount)")
                        //this works
                        Row(product: product)
                    }
                }
                
//                NavigationLink(destination: ProductDetailsView3(product: viewModel.product)) {
//                    //this doesn't work
//                    Text("product count = \(viewModel.product.productCount)")
//                    //this works
////                    Row(product: viewModel.product)
//                }
                
            }
            
        }
       
    }
}

class HomePageViewModel: ObservableObject {
    
    @Published var products: [Product] = [
        Product(productId: 1, productName: "Milk", productCount: 2),
        Product(productId: 2, productName: "Apples", productCount: 5),
        Product(productId: 3, productName: "Biscuits", productCount: 0)
    ]
    
//    @Published var product: Product =
//        Product(productId: 1, productName: "Milk", productCount: 2)
    
    init() {
    }
}

#Preview {
    HomePageView3()
}
