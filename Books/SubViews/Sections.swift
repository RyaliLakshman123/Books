//
//  Sections.swift
//  Books
//
//  Created by Sameer Nikhil on 17/06/25.
//

import SwiftUI

struct Sections: View {
    
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 30) {
                        HStack {
                            Text("Sections")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .fontDesign(.serif)
                                .foregroundColor(.white)
                            
                            Spacer()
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
                                Image(systemName: "faxmachine")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("Fiction & Literature")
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
                                Image(systemName: "tortoise.circle")
                                    .font(.title2)
                                    .padding(.horizontal)
                                
                                Text("Non-Fiction")
                                    .font(.title3)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.headline)
                                    .padding(.horizontal)
                            }
                            .padding(.top, -20)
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
                        Text("Sections")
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
    Sections()
        .preferredColorScheme(.dark)
}
