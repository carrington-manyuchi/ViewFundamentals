//
//  TextEditorNotes.swift
//  ViewFundamentals
//
//  Created by Manyuchi, Carrington C on 2025/12/06.
//

import SwiftUI

struct TextEditorNotes: View {
    @State private var bio = ""
    
    var body: some View {

        VStack {
            TextEditor(text: $bio)
                .keyboardType(.alphabet)
                .textInputAutocapitalization(.never)
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.clear)
                        .stroke(.black, lineWidth: 2)
                }
                .foregroundStyle(.white)
                .scrollContentBackground(.hidden)
                .frame(height: 150)
                .background(Color.gray)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal)
                
            
            Text("Hello Word")
                .font(.title3)
                .foregroundStyle(.red)
                .frame(width: 200, height: 200)
                .background(.green)
            
            Image(systemName: "person.fill")
                .resizable()
                .frame(width: 100, height: 100)
            
            
            Capsule()
                .font(.body)
                .frame(width: 100, height: 50)

        }
    }
}

#Preview {
    TextEditorNotes()
}
