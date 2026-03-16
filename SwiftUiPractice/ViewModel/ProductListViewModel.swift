//
//  ProductListViewModel.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 04/02/2026.
//

import Foundation
@MainActor
final class ProductListViewModel: ObservableObject {
    
    @Published var products: [Product] = []
    @Published var isLoadingState:Bool = false
    @Published var errorMsg:String?
    

    func getProducList() async{
        isLoadingState = true
        errorMsg = nil
        
        do {
            let response: ProductListModel = try await ApiService.shared.request(url: "https://dummyjson.com/products", method: .get)
            self.products = response.products
            print(response)
           
        }
        catch {
            self.errorMsg = error.localizedDescription
        }
        isLoadingState = false
    }
    

    
}
