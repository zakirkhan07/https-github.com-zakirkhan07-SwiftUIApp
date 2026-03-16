//
//  ProductDetailViewModel.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 21/02/2026.
//

import Foundation

final class ProductDetailViewModel: ObservableObject{
    @Published var products: Product?
    @Published var isLoadingState:Bool = false
    @Published var errorMessage: String?
    
    
    func getProductDetails(id: Int) async{
        isLoadingState = true
        errorMessage = nil
        
        do {
            let response:Product = try await ApiService.shared.request(url: "https://dummyjson.com/products/\(id)", method: .get)
            self.products = response
            
        }
        
        catch {
            self.errorMessage = error.localizedDescription
        }
       isLoadingState = false
    }
}
