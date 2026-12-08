//
//  ContentView.swift
//  RAG_App
//
//  Created by pruthvi onkar on 31/8/2025.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = RAGViewModel(viewState: .init(textContent: "",
                                                                       answerContent: ""))
    
    var body: some View {
        VStack {
            Text("What do you want to search for?")
                .font(.headline)
            TextField("Enter the text", text: $viewModel.viewState.textContent)
                .border(.gray)
            Button {
                viewModel.handleEvent(event: .submit)
            } label: {
                Text("Submit")
                    .bold()
            }.padding(.bottom, 20)
            
            Text(viewModel.viewState.answerContent)
                .font(.subheadline)
                .foregroundStyle(.green)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
