//
//  ContentView2.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 08/08/25.
//

import SwiftUI

//not recommended to use here. why?
//let productManager = ProductManager.shared

struct ContentView2: View {
    
    //right place to create a variable and inject it
    let productManager = ProductManager.shared
    
    var body: some View {
        
        HomePageView2()
            .environmentObject(productManager)
        //or simple
//            .environmentObject(ProductManager.shared)
    }
}

#Preview {
    ContentView()
}
