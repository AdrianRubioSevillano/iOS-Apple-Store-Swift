//
//  CartManager.swift
//  tiendaApple
//
//  Created by Administrador on 28/5/25.
//

import Foundation
import UIKit

class CartManager {
    static let shared = CartManager()
    
    private init() {}
    
    var items: [Devices] = []
    
    func add(_ device: Devices) {
        items.append(device)
    }
    
    func clear() {
        items.removeAll()
    }
}
