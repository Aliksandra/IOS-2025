//
//  AuthView2.swift
//  Phylo
//
//  Created by Sasha  on 23/08/2025.
//

import SwiftUI

struct AuthView: View {
    
    @ObservedObject private var vm = AuthVM()
    var body: some View {
        NavigationView {
            if vm.signingUp {
                SignUp(vm: vm)
            } else {
                SignIn(vm: vm)
            }
        }.navigationTitle("Welcome to Phylo")
    }
}

struct SignUp: View {
    
    @ObservedObject var vm: AuthVM
    
    var body: some View {
        VStack {
            Form {
                Section("Email") {
                    TextField("Email", text: $vm.email)
                }
                Section("Password") {
                    SecureField("Password", text: $vm.password)
                }
                Section("Confirm Password") {
                    SecureField("Confirm Password", text: $vm.confirmPassword)
                }
                Button("Sign up") {
                    vm.signUp()
                }.buttonStyle(.borderless)
            }
            Button("Sign in instead") {
                vm.moveToSignIn()
            }.buttonStyle(.borderless)
        }
    }
}

struct SignIn: View {
    
    @ObservedObject var vm: AuthVM
    
    var body: some View {
        VStack {
            Form {
                Section("Email") {
                    TextField("Email", text: $vm.email)
                }
                Section("Password") {
                    SecureField("Password", text: $vm.password)
                }
                Button("Sign in") {
                    vm.signIn()
                }.buttonStyle(.borderless)

            }
            Button("Sign up instead") {
                vm.moveToSignUp()
            }.buttonStyle(.borderless)
        }
    }
}

#Preview {
    return AuthView()
}
