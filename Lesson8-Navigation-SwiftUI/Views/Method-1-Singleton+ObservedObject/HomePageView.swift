//
//  HomePageView.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 07/08/25.
//

import SwiftUI



// Aim
// Case - 1: Using simplistic navigation view
// 1. Create 3 screens
// 2. Screen 1 - List of products with their count in cart
// 3. Click any screen
// 4. Go to screen 2 - Ability to change count of product with stepper
// 5. Tap on Buy now
// 6. Open screen 3 - Order placed Successfully

// On change of count it should reflect in screen 1
//  a. Method 1: Creating a global manager
//  b. Method 2: Creating a binding and passing it to screen 2
//  c. Using Combine for observation
// I should be able to go back too
// Using basic navigation view for this


struct HomePageView: View {
    @ObservedObject var productManager = ProductManager.shared
    
    var body: some View {
        NavigationView {
            List {
                ForEach(productManager.products, id: \.self) { product in
                    //here it is possible that, product copy is being passed as product is a struct object
                    NavigationLink(destination: ProductDetailsView(product: product), label: {
                       Row(product: product)
                    })
                    .padding()
                }
                .listRowInsets(EdgeInsets())
                Button {
                    print("printing products: \(productManager.products)")
                } label: {
                    Text("Get updated products in manager")
                }
            }
           

        }
        .onAppear {
            print("printing products: \(productManager.products)")
        }
    }
}

#Preview {
    HomePageView()
}
