//
//  ContentView6.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 10/08/25.
//

import SwiftUI

struct ContentView6: View {
    
    @StateObject var navRouter: NavRouter = NavRouter()
    
    var body: some View {
        NavigationStack(path: $navRouter.path) {
            HomePageView6()
                .navigationDestination(for: NavDestination.self) { destination in
                    switch destination {
                    case .home:
                        HomePageView6()
                    case .productDetailsView(let product):
                        ProductDetailsView6(product: product)
                    case .orderSuccessful:
                        OrderPlacedView6()
                    }
                }
        }
        .environmentObject(navRouter)
    }
}

#Preview {
    ContentView6()
}
