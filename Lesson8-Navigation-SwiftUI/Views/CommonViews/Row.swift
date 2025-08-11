//
//  Row.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 08/08/25.
//

import SwiftUI

struct Row: View {
    
    @ObservedObject var product: Product
    
    var body: some View {
        HStack(spacing: 16) {
            Text("\(product.productId)")
            Text("\(product.productName) - ")
            Text("\(product.productCount)")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}


//#Preview {
//    Row()
//}
