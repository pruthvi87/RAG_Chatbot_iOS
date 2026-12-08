//
//  RAGViewModel.swift
//  RAG_App
//
//  Created by pruthvi onkar on 31/8/2025.
//

import SwiftUI

@MainActor
final class RAGViewModel: ObservableObject {
    
    @Published var viewState: RAGViewState
    
    private let client: RAGClient
    
    private var task: Task<Void, any Error>?
    
    init(viewState: RAGViewState) {
        self.viewState = .init(textContent: "", answerContent: "")
        client = .init()
    }
    
    func handleEvent(event: RAGEvent) {
        switch event {
        case .submit:
            print(viewState.textContent)
            task?.cancel()
            task = Task {
                if let answer = try await client.fetchAnswer(for: viewState.textContent) {
                    print(answer.answer.content)
                    self.viewState.answerContent = answer.answer.content
                }
            }
        }
    }
}

struct RAGViewState {
    var textContent: String
    var answerContent: String
}

enum RAGEvent: Equatable {
case submit
}

