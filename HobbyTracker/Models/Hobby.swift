//
//  Hobby.swift
//  HobbyTracker
//
//  Created by Sabhee Rehman on 9/28/25.
//
import Foundation
//Hobby Id, Name, and Emoji Link
struct Hobby: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let emoji: String
}
