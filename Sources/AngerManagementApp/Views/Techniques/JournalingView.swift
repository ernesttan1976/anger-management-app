import SwiftUI

struct JournalingView: View {
    @State private var text: String = ""
    @State private var showSuccess = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Journaling")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)
            
            Text("Write about your thoughts and feelings")
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
            
            TextEditor(text: $text)
                .frame(minHeight: 300)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                .padding()
            
            Button(action: {
                saveJournalEntry()
            }) {
                Text("Save Entry")
                    .font(Font.headline)
                    .foregroundColor(Color.white)
                    .frame(maxWidth: CGFloat.infinity)
                    .padding()
                    .background(Color.brown)
                    .cornerRadius(15)
            }
            .padding(Edge.Set.horizontal)
            .disabled(text.isEmpty)
            
            if showSuccess {
                Text("Entry saved!")
                    .foregroundColor(Color.green)
            }
        }
        .padding()
        .navigationTitle("Journaling" as String)
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
            #endif
    }
    
    private func saveJournalEntry() {
        // Save journal entry and award points
        // TODO: Implement
        withAnimation {
            showSuccess = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            showSuccess = false
            text = ""
        }
    }
}

