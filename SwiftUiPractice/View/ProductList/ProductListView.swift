//
//  ProductListView.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 04/02/2026.
//

import SwiftUI

struct ProductListView: View {
    @EnvironmentObject var authManager: AuthManager
    @StateObject private var vm = ProductListViewModel()
    var body: some View {
        NavigationStack {
            
            VStack{
                if  vm.isLoadingState {
                    ProgressView()
                }
                if let errorMsg = vm.errorMsg{
                    Text(errorMsg)
                        .foregroundColor(.red)
                }
                List(vm.products) { product in
                    VStack (alignment: .leading){
                        NavigationLink(value: product.id){
                            ProductRowView(producData: product)
                        }
                       
                       

        
                        
                    }
                    
                }
                Button("Logout"){
                    authManager.logOut()
                }
                
            }.navigationTitle("Products")
                .navigationDestination(for: Int.self){id in
                  ProductDetailView(productId: id)
                    
                }
                .navigationDestination(for: String.self, destination: { value in
                    if value == "caart" {
                        CartView()
                    }
                })
            .task {
                await vm.getProducList()
            }
            
            
        }
        
    }
}
