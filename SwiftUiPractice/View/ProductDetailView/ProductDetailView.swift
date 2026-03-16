//
//  ProductDetailView.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 24/02/2026.
//

import SwiftUI

struct ProductDetailView: View {
    let productId: Int
    @StateObject private var productViewModel = ProductDetailViewModel()
    @EnvironmentObject private var cartManager: CartManager
    var body: some View {
        
        ScrollView {
            
            if(productViewModel.isLoadingState){
                ProgressView()
            }
            if let errorMessage = productViewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
            }
            else if let product = productViewModel.products {
                
                VStack{
                    
                    if let url = URL(string: product.thumbnail){
                        AsyncImage(url:  url){
                            image in image
                                .resizable()
                                .scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                    }
                    
                    
                   
                            Text(product.title)
                                .font(.title)
                            Text(product.description)
                            
                            Text(product.brand ?? "")
                            
                            
                    HStack(alignment: .center){
                        Text("\(product.price)")
                        Spacer()
                        
                        Button("Add") {
                            print("called")
                            cartManager.addToCart(product: product)
                            print("🔥 2. CartManager called")
                            print("\(cartManager.totalItems)")
                        }
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.green)
                        .cornerRadius(12)
                      
                        
                
                
                    }
                          
                    
                }
                
                
               
                //                    Button(action: {
                //                           // Action to perform when the button is tapped
                //                         }) {
                //                           Label("",systemImage: "heart.fill")
                //                             .padding()
                //                             .foregroundColor(.white)
                //                             .background(Color.blue)
                //                             .cornerRadius(10)
                //                         }
                //                    NavigationLink(value: "cart"){
                //                        Text("Go to cart")
                //                    }
                
                
            }
        }
        .task {
            print("Fetching products \(productId)")
            await productViewModel.getProductDetails(id: productId)
            print("api done")
        }
        .navigationTitle("Product Details")
        .toolbar{
            ToolbarItem(placement: .navigationBarTrailing){
                NavigationLink(destination: CartView()){
                    ZStack{
                        Image(systemName: "cart")
                        if cartManager.totalItems > 0 {
                            Text("\(cartManager.totalItems)")
                           
                                .foregroundColor(.white)
                                .padding(5)
                                .background(Color.red)
                                .clipShape(Circle())
                                .offset(x:10 , y: -10)
                        }
                        
                        
                    }
                }
            }
            
        }
    }
}
