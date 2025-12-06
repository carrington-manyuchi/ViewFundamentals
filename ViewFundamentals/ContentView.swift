//
//  ContentView.swift
//  ViewFundamentals
//
//  Created by Manyuchi, Carrington C on 2025/12/06.
//

import SwiftUI

struct ContentView: View {
    @State private var username = ""
    
    var body: some View {
        VStack {
            TextField("Username", text: $username)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 30)
                .font(.system(size: 15, weight: .semibold))
                .keyboardType(.alphabet)
                .textContentType(.username)
        }
    }
}

#Preview {
    ContentView()
}
