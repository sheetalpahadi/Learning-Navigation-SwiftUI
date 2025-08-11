//
//  NavRouter.swift
//  Lesson8-Navigation-SwiftUI
//
//  Created by Admin on 10/08/25.
//

import Foundation
import SwiftUI

final class NavRouter: ObservableObject {
    @Published var path: NavigationPath = NavigationPath()
    
    func push(_ destination: NavDestination) {
        path.append(destination)
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}

enum NavDestination: Hashable {
    case home
    case productDetailsView(product: Product)
    case orderSuccessful
}
