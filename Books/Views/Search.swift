//
//  Search.swift
//  Books
//
//  Created by Sameer Nikhil on 13/06/25.
//

import SwiftUI

struct Search: View {
    
    @State private var activeID: String? = books.first?.id
    @State private var scrollPosition: ScrollPosition = .init(idType: String.self)
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 4) {
                    ForEach(books) { book in
                        BookCardView(book: book, size: geometry.size)
                            .frame(width: geometry.size.width - 30)
                            .zIndex(activeID == book.id ? 1000 : 1)
                    }
                }
                .scrollTargetLayout()
            }
            .safeAreaPadding(15)
            .scrollTargetBehavior(.viewAligned(limitBehavior: .always))
            .scrollPosition($scrollPosition)
            .onChange(of: scrollPosition.viewID(type: String.self)) { oldValue, newValue in
                activeID = newValue
            }
            .scrollIndicators(.hidden)
        }
    }
}

#Preview {
    Search()
        .preferredColorScheme(.dark)
}
