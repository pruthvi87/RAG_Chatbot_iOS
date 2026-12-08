//
//  RAGClient.swift
//  RAG_App
//
//  Created by pruthvi onkar on 31/8/2025.
//

import Foundation

struct Answer: Decodable {
    let answer: Content
    
    struct Content: Decodable {
        let content: String
    }
}

struct RAGClient {
    private let url = URL(string: "http://localhost:8000/ask")
    
    func fetchAnswer(for query: String) async throws -> Answer? {
        
        var request = URLRequest(url: url!)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        
        let jsonData = try JSONSerialization.data(withJSONObject: ["question": query], options: [])
        request.httpBody = jsonData
        
        do {
            let (data, urlResponse) = try await URLSession.shared.data(for: request)
            print(urlResponse)
            let answer = try JSONDecoder().decode(Answer.self, from: data)
            return answer
        } catch {
            print(error)
        }
        return nil
    }
    
}
