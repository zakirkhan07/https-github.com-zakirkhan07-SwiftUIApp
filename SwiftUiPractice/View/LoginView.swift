//
//  LoginView.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 19/01/2026.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject  var authManager: AuthManager
    @StateObject private var vm = LoginViewModel()
    var body: some View {
 
        
        VStack{
            Text("Login")
                .font(.title)
                .fontWeight(.bold)
                .padding(.top)
            VStack(alignment: .leading){
                Text("Email")
                    .font(.headline)
                TextField("Username", text: $vm.username)
                SecureField("password", text: $vm.password)
                
                if vm.isLoading {
                    ProgressView()
                }
                
                Button("Login") {
                    Task {
                        
                        await vm.login(authManager: authManager)
                        print(vm.isErrorMessage ?? "")
                        print("login")
                    }
                }
                if let error = vm.isErrorMessage {
                    Text(error).foregroundStyle(.red)
                }
            }.padding(.leading)
            
            
        
        }
       
    }
}

#Preview {
    LoginView()
}
