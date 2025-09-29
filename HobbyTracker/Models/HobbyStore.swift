import Foundation
//Premade List of Hobbies
final class HobbyStore: ObservableObject {
    @Published var hobbies: [Hobby] = [
        Hobby(name: "Reading", emoji: "📚"),
        Hobby(name: "Running", emoji: "🏃‍♂️"),
        Hobby(name: "Cooking", emoji: "👨‍🍳"),
        Hobby(name: "Photography", emoji: "📷"),
        Hobby(name: "Gardening", emoji: "🪴"),
        Hobby(name: "Gaming", emoji: "🎮"),
        Hobby(name: "Painting", emoji: "🎨"),
        Hobby(name: "Music", emoji: "🎵"),
        Hobby(name: "Cycling", emoji: "🚴‍♀️"),
        Hobby(name: "Yoga", emoji: "🧘")
    ]

    func containsDuplicate(name rawName: String) -> Bool {
        let target = rawName.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return hobbies.contains { $0.name.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == target }
    }
    //Prompted with ChatGPT. Write a Swift function called add inside a class that manages an array of Hobby objects. The function should take two parameters, name (String) and emoji (String). It should trim whitespace/newlines from the name, check that the result is not empty, and if valid, append a new Hobby with the trimmed name and the given emoji to the hobbies array.
    func add(name: String, emoji: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        hobbies.append(Hobby(name: trimmed, emoji: emoji))
    }
}
