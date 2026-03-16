//
//  CartManager.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 03/03/2026.
//

import Foundation
final class CartManager: ObservableObject {
    @Published var cartItems: [CartModel] = []
    @Published var errorMessage: String?
  //emilys  @Published var totalItems: Int = 0
    
    func addToCart(product:Product) {
        if let index = cartItems.firstIndex(where: {$0.id == product.id}) {
            cartItems[index].quantity += 1
            
        }
        else {
            let item = CartModel(quantity: 1, id: product.id, product: product)
            cartItems.append(item)
        }
    }
    
    func removeFromCart(productId: Int){
        cartItems.removeAll{$0.id == productId}
    }
    var totalItems : Int {
        cartItems.reduce(0){$0 + $1.quantity}
    }
    func decreaseTheQuanity(productId: Int){
        if let index = cartItems.firstIndex(where: {$0.id == productId}) {
            if cartItems[index].quantity > 1 {
                cartItems[index].quantity -= 1
            }
            else {
                cartItems.remove(at: index)
                
            }
            
        }
       
    }
}
