import Foundation

#if canImport(OpenAI)
    import OpenAI
#endif

class AIService {
    static let shared = AIService()

    private var openAIClient: OpenAI?
    private var anthropicAPIKey: String?

    private init() {
        loadAPIKeys()
    }

    private func loadAPIKeys() {
        if let openAIKey = KeychainHelper.shared.get(key: "openai_api_key") {
            openAIClient = OpenAI(apiToken: openAIKey)
        }
        anthropicAPIKey = KeychainHelper.shared.get(key: "anthropic_api_key")
    }

    func setOpenAIKey(_ key: String) -> Bool {
        if KeychainHelper.shared.save(key: "openai_api_key", value: key) {
            openAIClient = OpenAI(apiToken: key)
            return true
        }
        return false
    }

    func setAnthropicKey(_ key: String) -> Bool {
        return KeychainHelper.shared.save(key: "anthropic_api_key", value: key)
    }

    func getSuggestion(
        for incident: Incident?, context: String,
        completion: @escaping (Result<String, Error>) -> Void
    ) {
        // Try OpenAI first, fallback to Claude if available
        if openAIClient != nil {
            getOpenAISuggestion(context: context, completion: completion)
        } else if anthropicAPIKey != nil {
            getAnthropicSuggestion(context: context, completion: completion)
        } else {
            completion(.failure(AIServiceError.noAPIKey))
        }
    }

    private func getOpenAISuggestion(
        context: String, completion: @escaping (Result<String, Error>) -> Void
    ) {
        guard let client = openAIClient else {
            completion(.failure(AIServiceError.noAPIKey))
            return
        }

        let prompt = """
            You are a helpful AI assistant for an anger management app. The user is working on managing their emotions.

            Context: \(context)

            Provide a brief, supportive, and actionable suggestion to help them manage their emotions. Be empathetic and practical.
            """

        #if canImport(OpenAI) && !SKIP
            guard
                let systemMessage = ChatQuery.ChatCompletionMessageParam(
                    role: ChatQuery.ChatCompletionMessageParam.Role.system,
                    content: "You are a supportive anger management coach."),
                let userMessage = ChatQuery.ChatCompletionMessageParam(
                    role: ChatQuery.ChatCompletionMessageParam.Role.user, content: prompt)
            else {
                completion(.failure(AIServiceError.invalidResponse))
                return
            }

            let messages: [ChatQuery.ChatCompletionMessageParam] = [
                systemMessage,
                userMessage,
            ]
            let query = ChatQuery(
                messages: messages,
                model: Model.gpt4
            )

            Task {
                do {
                    let result = try await client.chats(query: query)
                    if let content = result.choices.first?.message.content {
                        completion(.success(content))
                    } else {
                        completion(.failure(AIServiceError.invalidResponse))
                    }
                } catch {
                    completion(.failure(error))
                }
            }
        #else
            completion(.failure(AIServiceError.notImplemented))
        #endif
    }

    private func getAnthropicSuggestion(
        context: String, completion: @escaping (Result<String, Error>) -> Void
    ) {
        // Anthropic API implementation would go here
        // For now, return a placeholder
        completion(.failure(AIServiceError.notImplemented))
    }

    func getReframingSuggestion(
        for situation: String, completion: @escaping (Result<String, Error>) -> Void
    ) {
        let context =
            "The user is experiencing: \(situation). Help them reframe this situation in a more positive or balanced way."
        getSuggestion(for: nil, context: context, completion: completion)
    }
}

enum AIServiceError: Error {
    case noAPIKey
    case invalidResponse
    case notImplemented
}
