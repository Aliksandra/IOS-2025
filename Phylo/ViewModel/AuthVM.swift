//
//  AuthVM.swift
//  Phylo
//
//  Created by Sasha  on 02/08/2025.
//

import SwiftUI
import FirebaseAuth

class AuthVM: ObservableObject {
    @EnvironmentObject private var state: StateManager
    
    @Published var signingUp = false
    
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
        
    func signUp() {
        state.signUp(email: email, password: password)
    }
    
    func signIn() {
        state.signIn(email: self.email, password: self.password)
    }
    
    func moveToSignUp() {
        self.signingUp = true
    }
    
    func moveToLogIn() {
        self.signingUp = false
    }
}
