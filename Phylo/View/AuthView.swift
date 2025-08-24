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
                    if !vm.emailError.isEmpty {
                        ErrorLabel(vm.emailError)
                    }
                }
                Section("Password") {
                    SecureField("Password", text: $vm.password)
                    if !vm.passwordError.isEmpty {
                        ErrorLabel(vm.passwordError)
                    }
                }
                Section("Confirm Password") {
                    SecureField("Confirm Password", text: $vm.confirmPassword)
                    if !vm.passwordError.isEmpty {
                        ErrorLabel(vm.passwordError)
                    }
                }
                Button("Sign up") {
                    vm.signUp()
                }.buttonStyle(.borderless)
                
                if !vm.genericError.isEmpty {
                    ErrorLabel(vm.genericError)
                }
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
                    if !vm.emailError.isEmpty {
                        ErrorLabel(vm.emailError)
                    }

                }
                Section("Password") {
                    SecureField("Password", text: $vm.password)
                    if !vm.passwordError.isEmpty {
                        ErrorLabel(vm.passwordError)
                    }

                }
                Button("Sign in") {
                    vm.signIn()
                }.buttonStyle(.borderless)
                
                if !vm.genericError.isEmpty {
                    ErrorLabel(vm.genericError)
                }

            }
            Button("Sign up instead") {
                vm.moveToSignUp()
            }.buttonStyle(.borderless)
        }
    }
}

struct ErrorLabel: View {
    private var text: String
    
    init(_ text: String) {
        self.text = text
    }
    
    var body: some View {
        Text(self.text)
            .foregroundColor(.red)
    }
}

#Preview {
    return AuthView()
}
