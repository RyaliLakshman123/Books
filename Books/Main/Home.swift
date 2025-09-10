//
//  Home.swift
//  Books
//
//  Created by Sameer Nikhil on 13/06/25.
//

import SwiftUI

struct Home: View {
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        TabView {
            // Home Tab
            NavigationStack {
                VStack(spacing: 0) {
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 30) {
                            // Large Home title that scrolls with content
                            HStack {
                                Text("Home")
                                    .font(.largeTitle)
                                    .fontWeight(.bold)
                                    .fontDesign(.serif)
                                    .foregroundColor(.white)
                                
                                Spacer()
                                
                                // Profile section with badge and image
                                HStack(spacing: 15) {
                                    // Badge with number and arc
                                    ZStack {
                                        // Background arc
                                        // the below .degrees 135 will give u the curve
                                        Circle()
                                            .trim(from: 0, to: 0.75)
                                            .stroke(Color.cyan.opacity(0.3), lineWidth: 3)
                                            .frame(width: 40, height: 40)
                                            .rotationEffect(.degrees(135))

                                        // Number in center
                                        VStack(spacing: 0) {
                                            Text("0")
                                                .font(.system(size: 16, weight: .bold))
                                                .foregroundColor(.cyan)
                                            Text("5")
                                                .font(.system(size: 10))
                                                .foregroundColor(.cyan)
                                        }
                                        .offset(y: 5)
                                    }
                                    
                                    // Profile image
                                            Image("sameer")
                                                .resizable()
                                                .frame(width: 50, height: 50)
                                                .scaledToFit()
                                                .cornerRadius(25)
                                                .foregroundColor(.white)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.top, -10)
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
                            
                            // Continue section
                            VStack(alignment: .leading, spacing: 15) {
                                Text("Continue")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .fontDesign(.serif)
                                    .foregroundColor(.white)
                                    .padding(.horizontal)
                                
                                // Continue reading card
                                HStack(spacing: 15) {
                                    // Book thumbnail
                                            VStack {
                                                Image("iphone")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 80, height: 110)
                                                    .foregroundColor(.black)
                                                    .cornerRadius(10)
                                            }
                                        
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("iPhone User Guide for iOS 8.4")
                                            .font(.headline)
                                            .fontWeight(.semibold)
                                            .foregroundColor(.white)
                                        
                                        Text("Apple Inc.")
                                            .font(.subheadline)
                                            .foregroundColor(.gray)
                                        
                                        Text("Book • Sample")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    }
                                    
                                    Spacer()
                                    
                                    Button {
                                        
                                    } label: {
                                        Image(systemName: "ellipsis")
                                            .foregroundColor(.gray)
                                            .font(.title2)
                                    }
                                }
                                .padding()
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(15)
                                .padding(.horizontal)
                            }
                            
                            // More to Explore section
                            VStack(alignment: .leading, spacing: 15) {
                                Text("More to Explore")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .fontDesign(.serif)
                                    .foregroundColor(.white)
                                    .padding(.horizontal)
                                
                                VStack(spacing: 20) {
                                    // Fiction & Literature Card
                                    HStack(spacing: 0) {
                                        // Left side text
                                        VStack(alignment: .leading) {
                                            Text("Fiction &")
                                                .font(.headline)
                                                .fontWeight(.bold)
                                                .fontDesign(.serif)
                                                .foregroundColor(.white)
                                            
                                            Text("Literature")
                                                .font(.headline)
                                                .fontWeight(.bold)
                                                .fontDesign(.serif)
                                                .foregroundColor(.white)
                                            
                                            Spacer()
                                        }
                                        .padding(.leading, 25)
                                        .padding(.vertical, 20)
                                        
                                        Spacer()
                                        
                                        // Right side book covers
                                      
                                        HStack(spacing: 0) { // spacing between the images
                                            Image("dragon")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 170, height: 200)
                                                .padding(.top, 40)
                                                .padding(.horizontal, 5)

                                            Image("spartan")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 170, height: 200)
                                                .padding(.top, 60)
                                                .padding(.horizontal, -120)
                                            
                                            Image("escaperoom")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 170, height: 200)
                                                .padding(.top, 50)
                                                .padding(.horizontal, -60)
                                        }
                                        .padding(.horizontal, 10)
                                    }
                                    .frame(height: 200)
                                    .background(Color.gray.opacity(0.2))
                                    .cornerRadius(15)
                                    .padding(.horizontal)
                                    
                                    // Non-Fiction Card
                                    HStack(spacing: 0) {
                                        // Left side text
                                        VStack(alignment: .leading) {
                                            Text("Non-Fiction")
                                                .font(.headline)
                                                .fontWeight(.bold)
                                                .fontDesign(.serif)
                                                .foregroundColor(.white)
                                            
                                            Spacer()
                                        }
                                        .padding(.leading, 25)
                                        .padding(.vertical, 20)
                                        
                                        Spacer()
                                        
                                        // Right side book covers
                                        HStack(spacing: 0) { // spacing between the images
                                            Image("green")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 170, height: 200)
                                                .padding(.top, 40)
                                                .padding(.horizontal, 5)

                                            Image("quite")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 170, height: 200)
                                                .padding(.top, 60)
                                                .padding(.horizontal, -120)
                                            
                                            Image("nun")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 170, height: 200)
                                                .padding(.top, 50)
                                                .padding(.horizontal, -60)
                                        }
                                        .padding(.horizontal, 10)

                                    }
                                    .frame(height: 200)
                                    .background(Color.gray.opacity(0.2))
                                    .cornerRadius(15)
                                    .padding(.horizontal)
                                }
                                
                                VStack(alignment: .leading, spacing: 15) {
                                    HStack {
                                        Text("All-Time BestSelers")
                                            .font(.title2)
                                            .fontWeight(.bold)
                                            .fontDesign(.serif)
                                            .foregroundColor(.white)
                                            .padding(.horizontal)
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.gray)
                                            .padding(.horizontal, -20)
                                            .fontWeight(.semibold)
                                    }
                                    
                                    // all time best sellers
                                    VStack(spacing: 10) {
                                        ScrollView(.horizontal, showsIndicators: false) {
                                            HStack(spacing: 0) {
                                                Image("mountain")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("gold")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("stranger")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("encrypted")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("justice")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("lakes")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("brain")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("sword")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("dark")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                                
                                                Image("sport")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 200, height: 260)
                                                    .cornerRadius(10)
                                            }
                                            .padding(.horizontal)
                                        }
                                        .frame(height: 300)
                                        .background(Color.gray.opacity(0.2))
                                        .cornerRadius(15)
                                        .padding(.horizontal)
                                    }
                                    
                                    Spacer()
                                    
                                    // Reading Goals
                                      VStack(alignment: .leading, spacing: 15) {
                                          HStack {
                                              Text("Reading Goals")
                                                  .font(.title2)
                                                  .fontWeight(.bold)
                                                  .fontDesign(.serif)
                                                  .foregroundColor(.white)
                                              
                                              Spacer()
                                          }
                                          .padding(.horizontal, 110)
                                          
                                          VStack(alignment: .leading, spacing: 5) {
                                              Text("Read every day, see your stats soar and finish")
                                                  .foregroundColor(.gray)
                                                 
                                              Text("more books.")
                                                  .foregroundColor(.gray)
                                          }
                                          .padding(.horizontal)
                                          .padding(.top, -10)
                                          
                                          HStack {
                                              Spacer()
                                              Image(systemName: "rainbow")
                                                  .symbolRenderingMode(.multicolor)
                                                  .font(.system(size: 230))
                                                  .symbolEffect(
                                                      .variableColor
                                                          .iterative
                                                          .reversing
                                                  )
                                              Spacer()
                                          }
                                          .padding(.top, 10)
                                          
                                          // Half Circle Arc Progress
                                          VStack(spacing: 20) {
                                              ZStack {
                                                  // Content inside arc
                                                  VStack(spacing: 8) {
                                                      Text("Today's Reading")
                                                          .font(.system(size: 20, weight: .medium, design: .serif))
                                                          .foregroundColor(.white)
                                                      
                                                      Text("0:00")
                                                          .font(.system(size: 60, design: .serif))
                                                          .foregroundColor(.white)
                                                      
                                                      HStack {
                                                          Text("of your 5-minute goal")
                                                              .font(.system(size: 16))
                                                              .foregroundColor(.white)
                                                          
                                                          Image(systemName: "chevron.right")
                                                              .font(.system(size: 12))
                                                              .foregroundColor(.gray)
                                                      }
                                                  }
                                                  .offset(y: 30) // Move content down to center within the arc
                                              }
                                              .padding(.top, -70)
                                              
                                              Spacer()
                                              
                                              // Keep Reading Button
                                              Button(action: {
                                                  // Action for keep reading
                                              }) {
                                                  VStack(spacing: 4) {
                                                      Text("Keep Reading")
                                                          .font(.system(size: 18, weight: .medium))
                                                          .foregroundColor(.white)
                                                      
                                                      Text("iPhone User Guide for iOS 8.4")
                                                          .font(.system(size: 14))
                                                          .foregroundColor(.white)
                                                  }
                                                  .frame(maxWidth: .infinity)
                                                  .padding(.vertical, 5)
                                                  .background(Color.gray.opacity(0.3))
                                                  .cornerRadius(25)
                                              }
                                              .padding(.horizontal, 40)
                                          }
                                          .padding(.top, 20)
                                      }
                                }
                            }
                           
                            Divider()
                                .background(Color.white.opacity(0.3))

                            HStack {
                                Text("Terms and Conditions")
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(.gray)
                               
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .padding(.leading, -5)
                            }
                            
                            .padding(.horizontal)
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
                                Text("Home")
                                    .font(.headline)
                                    .fontWeight(.bold)
                                    .fontDesign(.serif)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            
            // Library Tab
            NavigationStack {
                Library()
            }
            .tabItem {
                Image(systemName: "books.vertical")
                Text("Library")
            }
            
            // Book Store Tab
            NavigationStack {
               BookStore()
            }
            .tabItem {
                Image(systemName: "bag")
                Text("Book Store")
            }
            
            // Search Tab
            NavigationStack {
                SearchView()
            }
            .tabItem {
                Image(systemName: "magnifyingglass")
                Text("Search")
            }
        }
        .background(.ultraThickMaterial)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    Home()
        .preferredColorScheme(.dark)
}
