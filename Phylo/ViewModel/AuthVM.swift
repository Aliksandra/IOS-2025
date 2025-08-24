//
//  AuthVM.swift
//  Phylo
//
//  Created by Sasha  on 02/08/2025.
//

import SwiftUI
import FirebaseAuth

import FirebaseFirestore

class AuthVM: ObservableObject {
    @Published var signingUp = false
    
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    private var db = Firestore.firestore()
                
    func signUp() {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                print("Error signing up: \(error.localizedDescription)")
                return
            }
            
            
            self.db.collection("users").addDocument(data: ["id": result!.user.uid])
            self.db.collection("users").document(result!.user.uid).collection("plants").addDocument(data: ["user_id": result!.user.uid])
        }
    }
    
    func signIn() {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                print("Error logging in: \(error.localizedDescription)")
            }
        }
    }
    
    func moveToSignUp() {
        self.signingUp = true
        email = ""
        password = ""
        confirmPassword = ""
    }
    
    func moveToSignIn() {
        self.signingUp = false
        email = ""
        password = ""
        confirmPassword = ""
    }
}
