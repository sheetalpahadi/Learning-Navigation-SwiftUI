//
//  HomePageView2.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 08/08/25.
//


import SwiftUI


//EnvironmentObject method for reflecting data changes across screens

struct HomePageView2: View {
    
    @EnvironmentObject var productManager: ProductManager
    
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
