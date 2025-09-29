import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: HobbyStore
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            Group {
                if store.hobbies.isEmpty {
                    // Empty state text per spec
                    Text("Add a hobby using the '+' button")
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 24)
                } else {
                    List(store.hobbies) { hobby in
                        HStack(spacing: 12) {
                            Text(hobby.emoji)
                                .font(.title2)
                            Text(hobby.name)
                                .font(.body)
                        }
                        .padding(.vertical, 4)
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Hobby Tracker")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.headline)
                    }
                    .accessibilityLabel("Add Hobby")
                }
            }
        }
        //Prompted with ChatGPTWrite SwiftUI code that uses .sheet to present an AddHobbyView. The sheet should be controlled by a @State variable called showingAdd. Pass the $showingAdd binding into the AddHobbyView initializer so it can dismiss itself.
        .sheet(isPresented: $showingAdd) {
            AddHobbyView(isPresented: $showingAdd)
        }
    }
}
