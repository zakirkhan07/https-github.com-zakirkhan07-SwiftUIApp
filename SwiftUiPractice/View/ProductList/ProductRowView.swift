//
//  ProductRowView.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 21/02/2026.
//

import SwiftUI

struct ProductRowView: View {
    let producData: Product
    var body: some View {
        VStack{
            HStack(spacing: 12) {
                AsyncImage(url: URL(string: producData.thumbnail)){image in image
                        .resizable()
                        .scaledToFill()
                    
                } placeholder: {
                    ProgressView()
                }
                VStack{
                    Text(producData.title)
                        .font(.title)
                    Text(producData.price, format: .currency(code: "INR"))
                }
            }
        }
    }
}


