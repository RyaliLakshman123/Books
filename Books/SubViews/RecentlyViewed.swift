//
//  RecentlyViewed.swift
//  Books
//
//  Created by Sameer Nikhil on 17/06/25.
//

import SwiftUI

struct RecentlyViewed: View {
    
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 30) {
                        HStack {
                            Text("Recently Viewed")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .fontDesign(.serif)
                                .foregroundColor(.white)
                            
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)
                        .background(
                            GeometryReader { geometry in
                                Color.clear
                                    .onAppear {
                                        scrollOffset = geometry.frame(in: .global).minY
                                    }
                                    .onChange(of: geometry.frame(in: .global).minY) { newValue in
                                        scrollOffset = newValue
                                    }
                            }
                        )
                        
                        // Recently Viewed Books Grid
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 20) {
                            ForEach(Array(books.enumerated()), id: \.element.id) { index, book in
                                NavigationLink {
                                    FilteredSearch(startingIndex: index)
                                } label: {
                                    VStack(spacing: 10) {
                                        Image(book.thumbnail)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 200)
                                        
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(book.title)
                                                .font(.headline)
                                                .fontWeight(.medium)
                                                .foregroundColor(.white)
                                                .multilineTextAlignment(.leading)
                                                .lineLimit(1)
                                            
                                            Text(book.author)
                                                .font(.subheadline)
                                                .foregroundColor(.gray)
                                                .multilineTextAlignment(.leading)
                                                .lineLimit(1)
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.horizontal)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                        
                        // Add some bottom padding
                        Spacer(minLength: 100)
                    }
                }
            }
            .toolbar(.hidden, for: .tabBar) //  Add this here to hide tab bar
            .navigationBarTitleDisplayMode(.inline)
            .background(Color.black)
            .navigationBarHidden(false)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    if scrollOffset < -50 {
                        Text("Recently Viewed")
                            .font(.headline)
                            .fontWeight(.bold)
                            .fontDesign(.serif)
                            .foregroundColor(.white)
                    }
                }
           }
        }
    }
}

// Filtered Search View that looks exactly like Search.swift but with filtered books
struct FilteredSearch: View {
    let startingIndex: Int
    
    @State private var activeID: String?
    @State private var scrollPosition: ScrollPosition = .init(idType: String.self)
    
    // Get filtered books starting from clicked book
    var filteredBooks: [Book] {
        let endIndex = min(startingIndex + 5, books.count)
        let booksSlice = Array(books[startingIndex..<endIndex])
        
        // If we don't have 5 books, cycle back to beginning
        if booksSlice.count < 5 {
            let remainingNeeded = 5 - booksSlice.count
            let additionalBooks = Array(books.prefix(remainingNeeded))
            return booksSlice + additionalBooks
        }
        
        return booksSlice
    }
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 4) {
                    ForEach(filteredBooks) { book in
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
        .onAppear {
            activeID = filteredBooks.first?.id
        }
    }
}

#Preview {
    RecentlyViewed()
        .preferredColorScheme(.dark)
}
