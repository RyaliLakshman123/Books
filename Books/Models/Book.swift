//
//  Book.swift
//  Books
//
//  Created by Sameer Nikhil on 13/06/25.
//

import SwiftUI

struct Book: Identifiable {
    var id: String = UUID().uuidString
    var title: String
    var author: String
    var rating: String
    var thumbnail: String
    var color: Color

}

let books: [Book] = [
    .init(title: "The Adventures of Sherlock Holmes",
          author: "Arthur Conan Doyle",
          rating: "4.8 (13.5K) • Crime & Thrillers",
          thumbnail: "SH",
          color: Color("Brown")), // Your existing Brown color
    
    .init(title: "Vengeance: A Debt to Collect",
          author: "Raven. J. Nightshade",
          rating: "4.3 (3.4K) • Crime",
          thumbnail: "black",
          color: Color("Black")),
    
    .init(title: "HACKED",
          author: "GERRY WINSTON",
          rating: "4.2 (3.4K) • Thriller",
          thumbnail: "hacked",
          color: Color("Hac")),
    
        .init(title: "BITE: PUSHED TO THE WALL",
              author: "GERRY WINSTON",
              rating: "4.7 (7.8K) • Thriller",
              thumbnail: "snake",
              color: Color("bite")),
    
        .init(title: "THE LEGENDARY VOYAGER",
              author: "GERRY WINSTON",
              rating: "4.6 (5.9K) • Adventure",
              thumbnail: "ship",
              color: Color("boat")),
]

let dummyText: String = "You get not one, not two, but 25 gripping mysteries in Arthur Conan Doyle’s first of five collections of Sherlock Holmes short stories. Follow the brilliant and eccentric Holmes and his loyal sidekick, Dr. Watson, as they journey to lavish country estates to investigate baffling cases involving indiscreet royal affairs, cheetahs, redheads, and gypsies. Every one of Conan Doyle’s tales is full of surprising – but always logical – twists. (Fun fact: This book includes “The Speckled Band,” the author’s self-proclaimed favorite of all of his Sherlock Holmes short stories.)"
