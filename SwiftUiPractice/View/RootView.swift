//
//  RootView.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 04/02/2026.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var authManager: AuthManager
    var body: some View {
        if authManager.isLoggedIn {
            ProductListView()
        }
        else {
            LoginView()
        }
    }
}

#Preview {
    RootView()
}
