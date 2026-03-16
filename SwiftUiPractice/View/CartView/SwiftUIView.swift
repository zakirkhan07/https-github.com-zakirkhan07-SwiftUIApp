//
//  SwiftUIView.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 25/02/2026.
//

import SwiftUI

struct CartView: View {
    // @StateObject private var vm = ProductListViewModel()
    @EnvironmentObject var cartManager: CartManager
    
    var body: some View {
        
        if cartManager.cartItems.isEmpty {
            ContentUnavailableView(
                "Cart is Empty",
                systemImage: "cart",
                description: Text("Add products to your cart")
            )
        }
        else {
            VStack{
                List(cartManager.cartItems){ item in
                    HStack{
                        
                        AsyncImage(url: URL(string: item.product.thumbnail)){
                            image in
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60 , height: 60)
                                .clipShape(Circle())
                        } placeholder: {
                            ProgressView()
                        }
                        
                        
                        VStack{
                            Text(
                                item.product.title
                                
                            )
                            Text(item.product.brand ?? "")
                            Text("Rs\(item.product.price)")
                        }
                        
                        HStack(spacing: 3){
                            Button {
                                print("callled decrease")
                                cartManager.decreaseTheQuanity(productId: item.id)
                                
                            }
                            label: {
                                Image(systemName: "minus.circle.fill")
                                    .foregroundColor(.white)
                                    .background(Color.green)
                                    .clipShape(Circle())
                                
                                
                            }
                            .buttonStyle(.plain)
                            .background(Color.green)
                            
                            Text("\(item.quantity)")
                            
                            
                            Button {
                                print("plus tapped")
                                cartManager.addToCart(product: item.product)} label:
                            {
                                
                                Image(systemName: "plus.circle.fill")
                                    .foregroundColor(.white)
                                    .background(Color.green)
                                    .clipShape(Circle())
                            }
                            .buttonStyle(.plain)
                            
                        }
                        
                        
                    }
                    
                }
                
            }
            
          
            
            .navigationTitle("Checkout Screen")
            
        }
    }
    
}

