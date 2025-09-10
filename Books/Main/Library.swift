//
//  Library.swift
//  Books
//
//  Created by Sameer Nikhil on 16/06/25.
//

import SwiftUI

struct Library: View {
    
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
       NavigationStack {
           VStack(spacing: 0) {
              ScrollView(showsIndicators: false) {
                  VStack(alignment: .leading, spacing: 30) {
                      // Header with ellipsis and Library title
                      HStack {
                          Text("Library")
                              .font(.largeTitle)
                              .fontWeight(.bold)
                              .fontDesign(.serif)
                              .foregroundColor(.white)
                          
                          Spacer()
                          
                          Button {
                              // Action for menu
                          } label: {
                              Image(systemName: "ellipsis")
                                  .font(.title3)
                                  .foregroundColor(.white)
                                  .padding(8)
                                  .background(Color.gray.opacity(0.3))
                                  .clipShape(Circle())
                          }
                      }
                      .padding(.horizontal)
                      .padding(.top, -10)
                      
                      Divider()
                          .background(Color.white.opacity(0.3))
                          .padding(.top, -20)
                      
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
                      
                      // Collections section
                       VStack(spacing: 15) {
                          NavigationLink {
                              Collections()
                          } label: {
                              HStack(spacing: 15) {
                                  Image(systemName: "line.3.horizontal.decrease")
                                      .font(.title2)
                                      .foregroundColor(.white)
                                  
                                  Text("Collections")
                                      .font(.title3)
                                      .foregroundColor(.white)
                                  
                                  Spacer()
                                  
                                  Image(systemName: "chevron.right")
                                      .font(.headline)
                                      .foregroundColor(.gray)
                              }
                              .padding(.horizontal)
                          }
                          
                           Divider()
                               .background(Color.white.opacity(0.9))
                               
                      }
                       .padding(.top, -30)
                      
                      // Books Grid
                      LazyVGrid(columns: [
                          GridItem(.flexible()),
                          GridItem(.flexible())
                      ], spacing: 20) {
                          // iPhone User Guide
                          VStack(spacing: 10) {
                              Image("sunset")
                                  .resizable()
                                  .scaledToFit()
                                  .frame(height: 250)
                                  
                              
                              HStack {
                                  Text("SAMPLE")
                                      .font(.caption)
                                      .fontWeight(.bold)
                                      .foregroundColor(.white)
                                      .padding(.horizontal, 8)
                                      .padding(.vertical, 4)
                                      .background(Color.red)
                                      .cornerRadius(10)
                                  
                                  Spacer()
                                  
                                  Button {
                                      // Action for menu
                                  } label: {
                                      Image(systemName: "ellipsis")
                                          .foregroundColor(.gray)
                                  }
                              }
                              .padding(.horizontal, 10)
                          }
                          
                          // The Art of War
                          VStack(spacing: 10) {
                              Image("eye")
                                  .resizable()
                                  .scaledToFit()
                                  .frame(height: 250)
                                
                              
                              HStack {
                                  Text("SAMPLE")
                                      .font(.caption)
                                      .fontWeight(.bold)
                                      .foregroundColor(.white)
                                      .padding(.horizontal, 8)
                                      .padding(.vertical, 4)
                                      .background(Color.red)
                                      .cornerRadius(10)
                                  
                                  Spacer()
                                  
                                  Button {
                                      // Action for menu
                                  } label: {
                                      Image(systemName: "ellipsis")
                                          .foregroundColor(.gray)
                                  }
                              }
                              .padding(.horizontal, 10)
                          }
                          
                          // Pride and Prejudice
                          VStack(spacing: 10) {
                              Image("ball")
                                  .resizable()
                                  .scaledToFit()
                                  .frame(height: 250)
                                 
                              
                              HStack {
                                  Text("SAMPLE")
                                      .font(.caption)
                                      .fontWeight(.bold)
                                      .foregroundColor(.white)
                                      .padding(.horizontal, 8)
                                      .padding(.vertical, 4)
                                      .background(Color.red)
                                      .cornerRadius(10)
                                  
                                  Spacer()
                                  
                                  Button {
                                      // Action for menu
                                  } label: {
                                      Image(systemName: "ellipsis")
                                          .foregroundColor(.gray)
                                  }
                              }
                              .padding(.horizontal, 10)
                          }
                          
                          // Pride and Prejudice
                          VStack(spacing: 10) {
                              Image("haunted")
                                  .resizable()
                                  .scaledToFit()
                                  .frame(height: 250)
                                 
                              
                              HStack {
                                  Text("SAMPLE")
                                      .font(.caption)
                                      .fontWeight(.bold)
                                      .foregroundColor(.white)
                                      .padding(.horizontal, 8)
                                      .padding(.vertical, 4)
                                      .background(Color.red)
                                      .cornerRadius(10)
                                  
                                  Spacer()
                                  
                                  Button {
                                      // Action for menu
                                  } label: {
                                      Image(systemName: "ellipsis")
                                          .foregroundColor(.gray)
                                  }
                              }
                              .padding(.horizontal, 10)
                          }
                          
                          // Pride and Prejudice
                          VStack(spacing: 10) {
                              Image("earth")
                                  .resizable()
                                  .scaledToFit()
                                  .frame(height: 250)
                                
                              
                              HStack {
                                  Text("SAMPLE")
                                      .font(.caption)
                                      .fontWeight(.bold)
                                      .foregroundColor(.white)
                                      .padding(.horizontal, 8)
                                      .padding(.vertical, 4)
                                      .background(Color.red)
                                      .cornerRadius(10)
                                  
                                  Spacer()
                                  
                                  Button {
                                      // Action for menu
                                  } label: {
                                      Image(systemName: "ellipsis")
                                          .foregroundColor(.gray)
                                  }
                              }
                              .padding(.horizontal, 10)
                          }
                      }
                      .padding(.horizontal)
                  }
                  .padding(.horizontal)
                  
                  Text("5 books")
                      .font(.subheadline)
                      .fontWeight(.medium)
                      .foregroundColor(.gray)
                      .padding(.horizontal, 20)
                      // Add some bottom padding
                      Spacer(minLength: 100)
                  }
               }
              .navigationBarTitleDisplayMode(.inline)
              .background(Color.black)
              .navigationBarHidden(false)
              .toolbar {
                  ToolbarItem(placement: .principal) {
                      if scrollOffset < -50 {
                          Text("Library")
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
    Library()
        .preferredColorScheme(.dark)
}
