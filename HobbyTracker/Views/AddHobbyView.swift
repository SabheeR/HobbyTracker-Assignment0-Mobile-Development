import SwiftUI

struct AddHobbyView: View {
    @EnvironmentObject var store: HobbyStore
    @Binding var isPresented: Bool

    @State private var name: String = ""
    @State private var selectedEmoji: String = "🙂"
    @State private var showDuplicateAlert = false
    @FocusState private var nameFocused: Bool

    // Emojis
    private let emojiChoices: [String] = ["🙂","😀","📚","🎮","🎨","📷","🪴","🎵","🏃‍♂️","🚴‍♀️",
                                          "🧘","⚽️","🏀","🧩","🧵","🧑‍💻","🍳","🧗","🎣","🚶"]

    // Validation: name 3–16 characters (inclusive)
    private var isValidNameLength: Bool {
        let count = name.trimmingCharacters(in: .whitespacesAndNewlines).count
        return (3...16).contains(count)
    }

    var body: some View {
        ZStack {
            // Background color per spec
            Color.blue.opacity(0.08).ignoresSafeArea()

            VStack(spacing: 20) {
                // Dismiss button (X) top-right per modal requirement
                HStack {
                    Spacer()
                    Button {
                        isPresented = false
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .symbolRenderingMode(.hierarchical)
                    }
                    .padding(.top, 8)
                }

                // Form content
                VStack(alignment: .leading, spacing: 16) {
                    Text("Add a new hobby")
                        .font(.title3).bold()

                    // TextField
                    TextField("Hobby name (3–16 chars)", text: $name)
                        .textInputAutocapitalization(.words)
                        .disableAutocorrection(true)
                        .padding(12)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .focused($nameFocused)

                    // Picker with 20 emojis
                    HStack {
                        Text("Emoji")
                        Spacer()
                        Picker("Emoji", selection: $selectedEmoji) {
                            ForEach(emojiChoices, id: \.self) { emoji in
                                Text(emoji).tag(emoji)
                            }
                        }
                        .pickerStyle(.menu)
                    }
                    .padding(12)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                    // Submit Button (size 20, custom color per spec)
                    Button(action: submit) {
                        Text("Submit")
                            .font(.system(size: 20, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.blue) // choose any color you like
                    .disabled(!isValidNameLength)
                    .opacity(isValidNameLength ? 1 : 0.5)
                }
                .padding(20)

                Spacer()
            }
        }
        // Keyboard dismissal helpers
        .onTapGesture { nameFocused = false }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { nameFocused = false }
            }
        }
        // Duplicate alert per spec
        .alert("This hobby has already been added", isPresented: $showDuplicateAlert) {
            Button("Cancel", role: .cancel) {}
        }
    }

    private func submit() {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard (3...16).contains(trimmed.count) else { return }

        if store.containsDuplicate(name: trimmed) {
            showDuplicateAlert = true
            return
        }

        store.add(name: trimmed, emoji: selectedEmoji)
        isPresented = false
    }
}
