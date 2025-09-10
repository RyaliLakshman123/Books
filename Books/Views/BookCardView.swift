//
//  BookCardView.swift
//  Books
//
//  Created by Sameer Nikhil on 13/06/25.
//

import SwiftUI

struct BookCardView: View {
    
    var book: Book
    var size: CGSize
    var parentHorizontalPadding: CGFloat = 15
    // scroll animation properties
    @State private var scrollProperties: ScrollGeometry = .init(contentOffset: .zero, contentSize: .zero, contentInsets: .init(), containerSize: .zero)
    @State private var scrollPosition: ScrollPosition = .init()
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
               TopCardView()
                    .containerRelativeFrame(.vertical) {value, _ in
                        value * 0.9
                    }
                    
                otherTextContents()
                    .frame(maxWidth: size.width - (parentHorizontalPadding * 2))
                    .padding(.bottom, 50)
            }
            .background(Color.black) // Add this line
            // to acheive the zoom effect when scrolling, simply apply a negative horizontal padding, in this case horizontal padding is set to 15
            // the main scrolling effect will be given by below code
            .padding(.horizontal, -parentHorizontalPadding * scrollProperties.topInsetProgress)
        }
       // .background(Color.black) // Add this line
        .scrollPosition($scrollPosition)
        .scrollClipDisabled()
        .onScrollGeometryChange(for: ScrollGeometry.self, of: {
            $0
        }, action: { oldValue, newValue in
            scrollProperties = newValue
        })
        .scrollIndicators(.hidden)
        .scrollTargetBehavior(BookScrollEnd(topInset: scrollProperties.contentInsets.top))
        .background {
            UnevenRoundedRectangle(topLeadingRadius: 15, bottomLeadingRadius: 0, bottomTrailingRadius: 0, topTrailingRadius: 15)
                .fill(Color.black) // Change from .background to Color.black
                .ignoresSafeArea(.all, edges: .bottom)
                .offset(y: scrollProperties.offsetY > 0 ? 0 : -scrollProperties.offsetY)
            // the main scrolling effect will be given by below code
                .padding(.horizontal, -parentHorizontalPadding * scrollProperties.topInsetProgress)
        }
    }
    
    // MARK: Top Card
    func TopCardView() -> some View {
        VStack(spacing: 15) {
            FixedHeaderView()
            
            // MARK: BOOK MAIN CONTENTS
            Image(book.thumbnail)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .padding(.top, 10)
            
            Text(book.title)
                .serifText(.title2, weight: .bold)
            
            
            Button {
                
            } label : {
                HStack(spacing: 6) {
                    Text(book.author)
                    
                    Image(systemName: "chevron.right")
                        .font(.callout)
                }
            }
            .padding(.top, -5)
            
            Label(book.rating, systemImage: "star.fill")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .foregroundColor(.white)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 4) {
                    Text("Book")
                        .fontWeight(.semibold).foregroundStyle(.white)
                        .foregroundColor(.white)
                    
                    Image(systemName: "info.circle")
                        .foregroundStyle(.white)
                        .foregroundColor(.white)
                }
                Text("October 1892 · 432 Pages")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
                    .foregroundColor(.white)
                
                HStack(spacing: 10) {
                    Button {
                        
                    } label : {
                        Label("Sample", systemImage: "book.pages")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 5)
                    }
                    .tint(.white.opacity(0.2))
                    
                    Button {
                        
                    } label : {
                       Text("Get")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 5)
                    }
                    .foregroundStyle(.black)
                    .tint(.white)
                }
                .buttonStyle(.borderedProminent)
                .padding(.top, 5)
            }
            .padding(15)
            // box colour will be given by below code
            .frame(width: size.width - 60) // Fixed width for consistent size
            .background(book.color.gradient, in: .rect(cornerRadius: 15))
        }
        .foregroundStyle(.white)
        .frame(maxWidth: size.width - (parentHorizontalPadding * 2))
        .frame(maxWidth: .infinity)
        .padding()
        .background {
            Rectangle()
                .fill(book.color) // Use book's dynamic color
        }
        .clipShape(UnevenRoundedRectangle(topLeadingRadius: 15, bottomLeadingRadius: 0, bottomTrailingRadius: 0, topTrailingRadius: 15))
    }
    
    // MARK: Other book text contents
    func otherTextContents() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("From the Publisher")
                .foregroundColor(.white)
                .serifText(.title3, weight: .semibold)
                .padding(10)
            
            Text("An Apple Books Classic")
                .foregroundColor(.gray)
                .padding(10)
                .padding(.top, -20)
            
            Text(dummyText)
                .fontWeight(.semibold)
                .foregroundStyle(.gray)
                .lineLimit(3)
                .padding(10)
                .padding(.top, -20)
            
            Divider()
                .background(Color.white.opacity(0.3))
           
            HStack {
                Text("Customer Reviews")
                    .fontDesign(.serif)
                    .foregroundColor(.white)
                    .font(.headline)
                    .padding(10)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .padding(.trailing, 10)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    // First review card
                    ZStack {
                        Rectangle()
                            .frame(width: 300, height: 100)
                            .foregroundColor(.gray.opacity(0.1))
                            .cornerRadius(10)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Sherlock book")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            Text("very good books for increasing detective skills.")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            HStack(spacing: 5) {
                                ForEach(0..<5, id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(.gray)
                                        .font(.system(size: 12))
                                }
                                
                                Text("May 15, Hughie")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                    .padding(.leading, 5)
                            }
                        }
                        .padding()
                        .frame(width: 280, alignment: .leading)
                    }
                    
                    // Second review card
                    ZStack {
                        Rectangle()
                            .frame(width: 300, height: 100)
                            .foregroundColor(.gray.opacity(0.1))
                            .cornerRadius(10)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("It's Sherlock Holmes")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            Text("it was bound to be great.")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            HStack(spacing: 5) {
                                ForEach(0..<4, id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(.gray)
                                        .font(.system(size: 12))
                                }
                                
                                Image(systemName: "star")
                                    .font(.system(size: 12))
                                    .foregroundStyle(.gray)
                                
                                Text("Feb 23, 2023, joe")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                    .padding(.leading, 5)
                            }
                        }
                        .padding()
                        .frame(width: 280, alignment: .leading)
                    }
                    
                    // Third review card
                    ZStack {
                        Rectangle()
                            .frame(width: 300, height: 100)
                            .foregroundColor(.gray.opacity(0.1))
                            .cornerRadius(10)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Super cool")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            Text("Best book ever")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            HStack(spacing: 5) {
                                ForEach(0..<5, id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(.gray)
                                        .font(.system(size: 12))
                                }
                                
                                Text("Jun 29, 2022, Butcher ")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                    .padding(.leading, 5)
                            }
                        }
                        .padding()
                        .frame(width: 280, alignment: .leading)
                    }
                    
                    // Fourth review card
                    ZStack {
                        Rectangle()
                            .frame(width: 300, height: 100)
                            .foregroundColor(.gray.opacity(0.1))
                            .cornerRadius(10)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Great book")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            Text("Best book")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            HStack(spacing: 5) {
                                ForEach(0..<4, id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(.gray)
                                        .font(.system(size: 12))
                                }
                                
                                Image(systemName: "star")
                                    .font(.system(size: 12))
                                    .foregroundStyle(.gray)
                                
                                Text("Nov 29, 2012, Frenchie")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                    .padding(.leading, 5)
                            }
                        }
                        .padding()
                        .frame(width: 280, alignment: .leading)
                    }
                    
                    // Fifth review card
                    ZStack {
                        Rectangle()
                            .frame(width: 300, height: 100)
                            .foregroundColor(.gray.opacity(0.1))
                            .cornerRadius(10)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("SwiftUI")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            Text("Book is great")
                                .font(.caption)
                                .foregroundColor(.white)
                            
                            HStack(spacing: 5) {
                                ForEach(0..<5, id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(.gray)
                                        .font(.system(size: 12))
                                }
                                
                                Text("Jun 29, 2019, GoldBerg")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                    .padding(.leading, 5)
                            }
                        }
                        .padding()
                        .frame(width: 280, alignment: .leading)
                    }
                }
                .padding(.horizontal, 20)
            }
           
            Divider()
                .background(Color.white.opacity(0.3))
            
            // other books
            HStack {
                Text("Other Books in This Series")
                    .fontDesign(.serif)
                    .foregroundColor(.white)
                    .font(.headline)
                    .padding(10)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .padding(.trailing, 10)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 40) {
                    VStack {
                        Image("art")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                          
                        
                        Text("The Art of War")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(width: 120)
                        
                        Text("Sun Tzu")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                               
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("rings")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                           
                        
                        Text("The Book of Five Rings")
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .frame(width: 120)
                            
                        
                        Text("Miyamoto Musashi")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("harry")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                          
                        
                        Text("Harry Potter and the Deathly Hallows")
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .frame(width: 120)
                            
                        
                        Text("J.K. Rowling")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("time")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                            
                        
                        Text("The War of the worlds")
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .frame(width: 120)
                        
                        Text("H.G.Wells")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("house")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                          
                        
                        Text("Crooked House")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(width: 120)
                        
                        Text("Agatha Christie")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, -10) // This gives 40 points on both sides
            
           Divider()
               .background(Color.white.opacity(0.3))
            
            // more books
            HStack {
                Text("More Books by Arthur Conan Doyle")
                    .fontDesign(.serif)
                    .foregroundColor(.white)
                    .font(.headline)
                    .padding(10)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .padding(.trailing, 10)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 40) {
                    VStack {
                        Image("sherlock")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                          
                        
                        Text("El último saludo de Sherlock Holmes")
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .frame(width: 120)
                        
                        Text("Arthur Conan Doyle")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("gun")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                            
                        
                        Text("Son dernier coup d'archet")
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .frame(width: 120)
                        
                        Text("Arthur Conan Doyle")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("blood")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                           
                        
                        Text("His Last Bow")
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .frame(width: 120)
                        
                        Text("Arthur Conan Doyle")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("holmes")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                          
                        
                        Text("His Last Bow")
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .frame(width: 120)
                        
                        Text("Arthur Conan Doyle")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("bow")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 200)
                           
                        
                        Text("His Last Bow")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(width: 120)
                        
                        Text("Arthur Conan Doyle")
                           .font(.subheadline)
                           .foregroundColor(.gray)
                           .padding(.horizontal, -50)
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 45, height: 20)
                                .foregroundColor(.blue)
                            Text("GET")
                                .font(.caption)
                                .foregroundColor(.white)
                                .fontWeight(.semibold)
                        }
                        .padding(.top, 5)
                        .padding(.horizontal, -50)
                    }
                    .frame(width: 120)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, -10)
            
           Divider()
               .background(Color.white.opacity(0.3))
            
            // customers
            HStack {
                Text("Customers Also Bought")
                    .fontDesign(.serif)
                    .foregroundColor(.white)
                    .font(.headline)
                    .padding(10)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .padding(.trailing, 10)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    VStack {
                        Image("money")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 100)
                           
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("hit")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 150)
                           
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("potter")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 150)
                        
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("jurasic")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 150)
                          
                    }
                    .frame(width: 120)
                    
                    VStack {
                        Image("hurt")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 150)
                          
                    }
                    .frame(width: 120)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, -10)
             
            Spacer()
            
           Divider()
               .background(Color.white.opacity(0.3))
            
            Text("Requirements")
                .foregroundColor(.white)
                .serifText(.title3, weight: .semibold)
                .padding(.top, 15)
                .padding(10)
            
            // MARK: Mock Requirements view
            VStack(alignment: .leading, spacing: 4) {
                Text("Apple Books")
                    .foregroundColor(.white)
                    .bold()
                    .font(.subheadline)
                    .padding(10)
                    .padding(.top, -25)
                
                Text("Requires iOS 12.0 or macos 10.14 or later.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(10)
                    .padding(.top, -20)
                
                Text("iBooks")
                    .bold()
                    .padding(.top, 5)
                    .foregroundColor(.white)
                    .font(.subheadline)
                    .padding(10)
                    .padding(.top, -15)
                
                Text("Requires iBooks 1.5 and iOS 4.3.3 or later, or a Mac with iBooks 1.0 and OS X 10.9 or later.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(10)
                    .padding(.top, -20)
                
                Divider()
                    .background(Color.white.opacity(0.3))
                
                Text("Versions")
                    .fontDesign(.serif)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .font(.title3)
                    .padding(.top, 25)
                    .padding(10)
                    .padding(.top, -20)
                
                Text("Book")
                    .font(.subheadline)
                    .bold()
                    .foregroundColor(.white)
                    .padding(10)
                    .padding(.top, -20)
                
                Text("Updated Mar 27, 2020")
                    .font(.caption)
                    .padding(10)
                    .foregroundColor(.gray)
                    .padding(.top, -20)
                
                Divider()
                    .background(Color.white.opacity(0.3))
                
                HStack {
                    Text("Terms and Conditions")
                        .foregroundColor(.white)
                        .font(.subheadline)
                        .padding(10)
                        
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                        .padding(.trailing, 10)
                }
            }
            .padding(.top, 5)
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 10)
        .background(Color.black)
    }
    
    
    // MARK:  FIXED HEADER VIEW
    func FixedHeaderView() -> some View {
        HStack(spacing: 10) {
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    scrollPosition.scrollTo(edge: .top)
                }
                
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title)
            }
            
            Spacer()
            
            Button {
                
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.title)
            }
            
            Button {
                
            } label: {
                Image(systemName: "ellipsis.circle.fill")
                    .font(.title)
            }
        }
        .buttonStyle(.plain)
        .padding()
        .foregroundStyle(.white, .white.tertiary)
        .background {
            GeometryReader { geometry in
                TransparentBlurView()
                    .frame(height: scrollProperties.contentInsets.top + 50)
                    .blur(radius: 10, opaque: false)
                    .frame(height: geometry.size.height, alignment: .bottom)
            }
            .opacity(scrollProperties.topInsetProgress)
        }
        .padding(.horizontal, -parentHorizontalPadding * scrollProperties.topInsetProgress)
        .offset(y: scrollProperties.offsetY < 20 ? 0 : scrollProperties.offsetY - 20)
        .zIndex(1000)
    }
}

#Preview {
    GeometryReader { geometry in
        BookCardView(book: books[0], size: geometry.size)
            .padding(.horizontal, 15)
    }
    .background(Color.black) // Change from .gray.opacity(0.15) to Color.black
}

struct BookScrollEnd: ScrollTargetBehavior {
    var topInset: CGFloat
    
    func updateTarget(_ target: inout ScrollTarget, context: TargetContext) {
        if target.rect.minY < topInset {
            target.rect.origin = .zero
        }
    }
}


extension View {
    func serifText(_ font: Font, weight: Font.Weight = .regular) -> some View {
       self
        .font(font)
        .fontWeight(weight)
        .fontDesign(.serif)
    }
}

extension ScrollGeometry {
   var offsetY: CGFloat {
       contentOffset.y + contentInsets.top
   }
   var topInsetProgress: CGFloat {
       guard contentInsets.top > 0 else { return 0 }
       // This will provide the progress value when the top of the scrollview reaches the top of the screen.
       // In this context, 0 represents the initial position, and 1 indicates the top of the scroll view has reached the top of the screen
       return max(min(offsetY / contentInsets.top, 1), 0)
   }
}
