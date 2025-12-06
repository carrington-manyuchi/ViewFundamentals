//
//  SignUpForm.swift
//  ViewFundamentals
//
//  Created by Manyuchi, Carrington C on 2025/12/06.
//

import SwiftUI

struct SignUpForm: View {
    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    @State private var showAlert: Bool = false
    @State private var showUsernameError: Bool = false
    @State private var showEmailError: Bool = false
    @State private var showPasswordError: Bool = false
    
    
    var body: some View {
        ZStack {
            Color.primaryTheme
                .ignoresSafeArea()
            VStack(alignment: .leading, spacing: 20) {
                Text("Sign Up")
                    .foregroundStyle(.white)
                    .font(.system(size: 30, weight: .heavy))
                
                Text("Username")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                
                TextField("Username", text: $username)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.username)
                    .textInputAutocapitalization(.never)
                
               if showUsernameError {
                   Text("Username is required.")
                       .font(.system(size: 15, weight: .semibold))
                       .foregroundStyle(.red)
                }
                
                Text("Email")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                
                if showEmailError {
                    Text("Email is required.")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.red)
                }
                
                Text("Password")
                    .foregroundStyle(.white)
                    .font(.system(size: 15, weight: .semibold))
                
                SecureField("Password", text: $password)
                    .textContentType(.password)
                    .keyboardType(.default)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()
                
                if showPasswordError {
                    Text("Password is required.")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.red)
                }
                
                    
                Button {
                    showUsernameError = false
                    showEmailError = false
                    showPasswordError = false
                    
                    guard !username.isEmpty else {
                        showUsernameError = true
                        return
                    }
                    
                    guard !email.isEmpty else {
                        showEmailError = true
                        return
                    }
                    
                    guard !password.isEmpty else {
                        showPasswordError = true
                        return
                    }
                    
                    username = ""
                    email = ""
                    password = ""
                    showAlert = true
                    
                } label: {
                    Text("Submit")
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 45)
                }
                .background(.black)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(.top)
                

                
                Spacer()
            }
            .padding(.horizontal)
            
        }
        
        .alert("Sign Up Completed", isPresented: $showAlert) {
            Button(role: .none) {
                
            } label: {
                Text("Ok")
            }

        } message: {
            Text("Your account has been created successfully")
        }

    }
}

#Preview {
    SignUpForm()
}
