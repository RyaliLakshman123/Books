//
//  SearchView.swift
//  Books
//
//  Created by Sameer Nikhil on 16/06/25.
//

import SwiftUI

struct SearchView: View {
    
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 30) {
                        HStack {
                            Text("Search")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .fontDesign(.serif)
                                .foregroundColor(.white)
                            
                            Spacer()
                        }
                        .padding(.horizontal, 30)
                        .padding(.top, -5)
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
                        
                        Divider()
                            .background(Color.white.opacity(0.3))
                            .padding(.top, -20)
                        
                        
                        VStack {
                            HStack {
                                HStack(spacing: 8) {
                                    Image(systemName: "magnifyingglass")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 16))
                                    
                                    TextField("Books & Audiobooks", text: .constant(""))
                                        .foregroundColor(.white)
                                        .font(.system(size: 16))
                                    
                                    Image(systemName: "mic.fill")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 16))
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(Color.gray.opacity(0.3))
                                .cornerRadius(10)
                                .frame(width: 350)
                                
                                Spacer()
                            }
                            .padding(.horizontal, 10)
                            .padding(.top, -50)
                        }
                        .padding()
                        
                       
                        NavigationLink {
                            RecentlyViewed()
                        } label: {
                            HStack(spacing: 15) {
                                Text("Recently Viewed")
                                    .fontDesign(.serif)
                                    .font(.title3)
                                    .foregroundColor(.white)
                                    .padding(.horizontal)
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .font(.headline)
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal)
                        }
                        .padding(.top, -20)
                       
                        
                        Divider()
                            .background(Color.white.opacity(0.3))
                            .padding(.top, -15)
                        
                        Spacer()
                        
                        VStack(spacing: 25) {
                            HStack {
                                Text("Trending")
                                    .fontDesign(.serif)
                                    .font(.title2)
                                    .bold()
                                    .padding(.horizontal, -170)
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("sense and sensibility")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("shivaji maharaj")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("the count of monte cristo")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("children story book")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("physiology of money")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("as a man thinketh")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("the alchemist")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("english speaking")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                Text("dracula")
                                    .font(.headline)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            
                        }
                        .padding(.horizontal)
                        .padding(.top, -40)
                        
                    }
                }
            }
            .padding(.top, -20)
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .background(Color.black)
            .navigationBarHidden(false)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    if scrollOffset < -50 {
                        Text("Search")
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

#Preview {
    SearchView()
        .preferredColorScheme(.dark)
}
