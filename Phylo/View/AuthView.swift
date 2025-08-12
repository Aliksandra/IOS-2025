//
//  AuthView.swift
//  Phylo
//
//  Created by Sasha  on 02/08/2025.
//

import Foundation
import SwiftUI

struct AuthView: View {
    @EnvironmentObject private var state: StateManager
    @ObservedObject private var vm = AuthVM()
    
    var body: some View {
        VStack {
            if state.loggedIn {
                PlantList()
                Text("Logged in")
            } else if vm.signingUp {
                SignUpForm(vm: vm)
            } else { // logging in
                SignInForm(vm: vm)
            }
        }
    }
}

struct SignInForm: View {
    @EnvironmentObject private var state: StateManager

    @ObservedObject var vm: AuthVM
    
    var body: some View {
        VStack {
            TextField("Email", text: $vm.email)
                .keyboardType(.emailAddress)
                .padding()
            
            SecureField("Password", text: $vm.password)
                .padding()
            VStack {
                Button("Sign in") {
                    vm.signIn()
                }.buttonStyle(.borderedProminent)
                    .clipShape(.capsule)
                    padding()
                Button("Sign up") {
                    vm.moveToSignUp()
                }.buttonStyle(.bordered)
                    .clipShape(.capsule)
                    .padding()
            }
        }
    }
}

struct SignUpForm: View {
    @EnvironmentObject private var state: StateManager

    @ObservedObject var vm: AuthVM
    var body: some View {
        Form {
            TextField("Email", text: $vm.email)
                .keyboardType(.emailAddress)
                .padding()
            
            SecureField("Password", text: $vm.password)
                .padding()
            SecureField("Confirm Password", text: $vm.confirmPassword)
                .padding()
            
            VStack {
                Button("Sign Up") {
                    vm.signUp()
                }.buttonStyle(.borderedProminent)
                    .clipShape(.capsule)
                    .padding()
                Button("Back to login") {
                    vm.moveToLogIn()
                }.buttonStyle(.bordered)
                    .clipShape(.capsule)
                    .padding()
            }.padding()
        }
    }
}

#Preview {
    AuthView()
        .environmentObject(StateManager())
}
