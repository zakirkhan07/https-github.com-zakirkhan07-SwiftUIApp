//
//  SwiftUiPracticeApp.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 19/01/2026.
//

import SwiftUI

@main
struct SwiftUiPracticeApp: App {
    @StateObject private var authManager = AuthManager()
    @StateObject private var cartManager = CartManager()
    var body: some Scene {
        WindowGroup {
            RootView().environmentObject(authManager)
                .environmentObject(cartManager)
            
        }
    }
}
