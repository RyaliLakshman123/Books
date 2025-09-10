//
//  Collections.swift
//  Books
//
//  Created by Sameer Nikhil on 16/06/25.
//

import SwiftUI

struct Collections: View {
    
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 30) {
                        HStack {
                            Text("Collections")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .fontDesign(.serif)
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Button {
                                // Action for menu
                            } label: {
                                Text("Edit")
                            }
                        }
                        .padding(.horizontal)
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
                        
                        VStack(spacing: 25) {
                            HStack {
                                Image(systemName: "arrow.forward.circle")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("Want to Read")
                                    .font(.title3)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                            }
                            .padding(.top, -30)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "checkmark.circle")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("Finished")
                                    .font(.title3)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "book")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("Books")
                                    .font(.title3)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "beats.headphones")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("Audiobooks")
                                    .font(.title3)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "text.page")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("PDFs")
                                    .font(.title3)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "book.pages")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("My Samples")
                                    .font(.title3)
                                
                                Spacer()
                               
                                
                                HStack {
                                    
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.gray)
                                        .font(.headline)
                                        .padding(.horizontal)
                                }
                                
                               
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            HStack {
                                Image(systemName: "icloud.and.arrow.down")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("Downloaded")
                                    .font(.title3)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                            
                            
                            HStack {
                                Image(systemName: "plus")
                                    .foregroundColor(.gray)
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("New Collection...")
                                    .font(.title3)
                                
                                Spacer()
                            }
                            .padding(.top, -20)
                            
                            Divider()
                                .background(Color.white.opacity(0.3))
                                .padding(.top, -15)
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .background(Color.black)
            .navigationBarHidden(false)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    if scrollOffset < -50 {
                        Text("Collections")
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
    Collections()
        .preferredColorScheme(.dark)
}
