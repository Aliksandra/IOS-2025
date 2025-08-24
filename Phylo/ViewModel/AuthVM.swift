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
    
    @Published var emailError: String = ""
    @Published var passwordError: String = ""
    @Published var confirmPasswordError: String = ""
    @Published var genericError: String = ""
    private var db = Firestore.firestore()
                
    func signUp() {        
        self.emailError = ""
        self.passwordError = ""
        self.confirmPasswordError = ""
        
        if email.isEmpty {
            self.emailError = "Email must not be empty"
            return
        }
        
        if password.isEmpty {
            self.passwordError = "Password must not be empty"
            return
        }
        
        if confirmPassword != password {
            self.passwordError = "Passwords must match"
            self.confirmPasswordError = "Passwords must match"
            return
        }
        
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error as NSError? {
                guard let errorCode = AuthErrorCode(rawValue: error.code) else {
                    self.genericError = "Unexpected error occured: \(error.code)"
                    return
                }
                
                switch errorCode {
                case .invalidEmail:
                    self.emailError = error.localizedDescription
                case .invalidCredential:
                    self.emailError = "Unknown email or password"
                    self.passwordError = "Unknown email or password"
                case .weakPassword:
                    self.passwordError = error.localizedDescription
                default:
                    self.genericError = "Unexpected error occured: \(error.code)"
                }
                
                print("Error signing up: \(error)")
                return
            }

            
            self.db.collection("users").addDocument(data: ["id": result!.user.uid])
        }
    }
    
    func signIn() {
        self.emailError = ""
        self.passwordError = ""
        
        if email.isEmpty {
            self.emailError = "Email must not be empty"
            return
        }
        
        if password.isEmpty {
            self.passwordError = "Password must not be empty"
            return
        }
        
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error as NSError? {
                guard let errorCode = AuthErrorCode(rawValue: error.code) else {
                    self.genericError = "Unexpected error occured: \(error.code)"
                    return
                }
                
                switch errorCode {
                case .invalidEmail:
                    self.emailError = error.localizedDescription
                case .invalidCredential:
                    self.emailError = "Unknown email or password"
                    self.passwordError = "Unknown email or password"
                default:
                    self.genericError = "Unexpected error occured: \(error.code)"
                }
                
                print("Error logging in: \(error)")
            }
        }
    }
    
    func moveToSignUp() {
        self.signingUp = true
        email = ""
        emailError = ""
        password = ""
        passwordError = ""
        confirmPassword = ""
        confirmPasswordError = ""
    }
    
    func moveToSignIn() {
        self.signingUp = false
        email = ""
        emailError = ""
        password = ""
        passwordError = ""
        confirmPassword = ""
        confirmPasswordError = ""
    }
}
