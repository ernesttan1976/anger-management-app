import SwiftUI

struct SettingsView: View {
    @State private var openAIKey: String = ""
    @State private var anthropicKey: String = ""
    @State private var showAPIKeys = false

    var body: some View {
        let form = Form {
                Section("AI Configuration") {
                    Toggle("Show API Keys", isOn: $showAPIKeys)

                    SecureField("OpenAI API Key", text: $openAIKey)
                        .disabled(!showAPIKeys)

                    SecureField("Anthropic API Key", text: $anthropicKey)
                        .disabled(!showAPIKeys)

                    Button("Save API Keys") {
                        saveAPIKeys()
                    }
                }

                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(Color.secondary)
                    }

                    Text("Anger Management App")
                        .foregroundColor(Color.secondary)
                }
            }
            .navigationTitle("Settings")
            .onAppear {
                loadAPIKeys()
            }
        return NavigationView {
            form
        }
    }

    private func loadAPIKeys() {
        if let key = KeychainHelper.shared.get(key: "openai_api_key") {
            openAIKey = key
        }
        if let key = KeychainHelper.shared.get(key: "anthropic_api_key") {
            anthropicKey = key
        }
    }

    private func saveAPIKeys() {
        if !openAIKey.isEmpty {
            _ = AIService.shared.setOpenAIKey(openAIKey)
        }
        if !anthropicKey.isEmpty {
            _ = AIService.shared.setAnthropicKey(anthropicKey)
        }
    }
}
