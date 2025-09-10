//
//  BookStore.swift
//  Books
//
//  Created by Sameer Nikhil on 16/06/25.
//

import SwiftUI

struct BookStore: View {
    
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
               ScrollView(showsIndicators: false) {
                   VStack(alignment: .leading, spacing: 30) {
                       // Header with ellipsis and Library title
                       HStack {
                           Text("Book Store")
                               .font(.largeTitle)
                               .fontWeight(.bold)
                               .fontDesign(.serif)
                               .foregroundColor(.white)
                           
                           Spacer()
                       }
                       .padding(.horizontal)
                       .padding(.top, -10)
                       
                       Divider()
                           .background(Color.white.opacity(0.3))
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
                       .padding(.top, -10)
                       // Collections section
                        VStack(spacing: 15) {
                           NavigationLink {
                               Sections()
                           } label: {
                               HStack(spacing: 15) {
                                   Image(systemName: "line.3.horizontal.decrease")
                                       .font(.title2)
                                       .foregroundColor(.white)
                                   
                                   Text("Sections")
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
                                .background(Color.white.opacity(0.3))
                       }
                        .padding(.top, -30)
                       
                       // Books Grid with separate titles
                       VStack(spacing: 15) {
                           ScrollView(.horizontal, showsIndicators: false) {
                               HStack(spacing: 20) {
                                   // First Collection
                                   VStack(spacing: 10) {
                                       HStack {
                                           VStack(alignment: .leading, spacing: 5) {
                                               Text("FEATURED COLLECTION")
                                                   .font(.caption)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                               
                                               Text("Biography")
                                                   .font(.title2)
                                                   .fontDesign(.serif)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                           }
                                           
                                           Spacer()
                                       }
                                       
                                       Image("coach")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 350, height: 220)
                                           .clipped()
                                           .cornerRadius(15)
                                   }
                                   .frame(width: 350)
                                   
                                   // Second Collection
                                   VStack(spacing: 10) {
                                       HStack {
                                           VStack(alignment: .leading, spacing: 5) {
                                               Text("FEATURED COLLECTION")
                                                   .font(.caption)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                               
                                               Text("Sports")
                                                   .font(.title2)
                                                   .fontDesign(.serif)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                           }
                                           
                                           Spacer()
                                       }
                                       
                                       Image("soccer")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 350, height: 220)
                                           .clipped()
                                           .cornerRadius(15)
                                   }
                                   .frame(width: 350)
                                   
                                   // Third Collection
                                   VStack(spacing: 10) {
                                       HStack {
                                           VStack(alignment: .leading, spacing: 5) {
                                               Text("FEATURED COLLECTION")
                                                   .font(.caption)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                               
                                               Text("History")
                                                   .font(.title2)
                                                   .fontDesign(.serif)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                           }
                                           
                                           Spacer()
                                       }
                                       
                                       Image("benjamin")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 350, height: 220)
                                           .clipped()
                                           .cornerRadius(15)
                                   }
                                   .frame(width: 350)
                                   
                                   // fourth Collection
                                   VStack(spacing: 10) {
                                       HStack {
                                           VStack(alignment: .leading, spacing: 5) {
                                               Text("FEATURED COLLECTION")
                                                   .font(.caption)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                               
                                               Text("Crime & Thriller")
                                                   .font(.title2)
                                                   .fontDesign(.serif)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                           }
                                           
                                           Spacer()
                                       }
                                       
                                       Image("car")
                                           .resizable()
                                           .scaledToFill()
                                           .frame(width: 350, height: 220)
                                           .clipped()
                                           .cornerRadius(15)
                                   }
                                   .frame(width: 350)
                                   
                                   // fifth Collection
                                   VStack(spacing: 10) {
                                       HStack {
                                           VStack(alignment: .leading, spacing: 5) {
                                               Text("FEATURED COLLECTION")
                                                   .font(.caption)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                               
                                               Text("Poetry")
                                                   .font(.title2)
                                                   .fontDesign(.serif)
                                                   .fontWeight(.bold)
                                                   .foregroundColor(.white)
                                           }
                                           
                                           Spacer()
                                       }
                                       
                                       Image("poetry")
                                           .resizable()
                                           .scaledToFill()
                                           .frame(width: 350, height: 220)
                                           .clipped()
                                           .cornerRadius(15)
                                   }
                                   .frame(width: 350)
                               }
                               .padding(.horizontal)
                           }
                       }
                       
                       // fiction and literature
                       VStack(alignment: .leading, spacing: 15) {
                           HStack {
                               Text("Fiction & Literature")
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
                                       Image("business")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("forest")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("ghost")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("cowboy")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("palace")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("crimson")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("political")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("wizard")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("shadow")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("woods")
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
                       }
                       
                       // top free
                       VStack(alignment: .leading, spacing: 15) {
                           HStack {
                               Text("Top Free")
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
                           
                           // Books List
                           VStack(spacing: 10) {
                               ScrollView(.horizontal, showsIndicators: false) {
                                   HStack(spacing: 20) {
                                       // First section - 3 books vertically
                                       VStack(spacing: 20) {
                                           // Book 1
                                           HStack(spacing: 15) {
                                               Image("crime")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("1")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("The Circle")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("PETT'S O MACDONALDS")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                           
                                           // Book 2
                                           HStack(spacing: 15) {
                                               Image("chess")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("2")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("The Mind of a Leader")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Kevin Anderson")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                           
                                           // Book 3
                                           HStack(spacing: 15) {
                                               Image("sheild")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("3")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("Sheild of Oak")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Selene Green")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                       }
                                       .frame(width: 350)
                                       .padding(.horizontal)
                                       
                                       // Second section - Next 3 books vertically
                                       VStack(spacing: 20) {
                                           // Book 4
                                           HStack(spacing: 15) {
                                               Image("guitar")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("4")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("Fireup Guitar")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Smith Cooper")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                           
                                           // Book 5
                                           HStack(spacing: 15) {
                                               Image("kungfu")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("5")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("Kung Fu")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Gerry Winston")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                           
                                           // Book 6
                                           HStack(spacing: 15) {
                                               Image("modern")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("6")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("Perplexia")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Gerry Winston")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                       }
                                       .frame(width: 350)
                                       .padding(.horizontal)
                                       
                                       // third section - Next 3 books vertically
                                       VStack(spacing: 20) {
                                           // Book 7
                                           HStack(spacing: 15) {
                                               Image("ocean")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("7")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("Mystic Emperors of the Deep")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Author Name")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                           
                                           // Book 8
                                           HStack(spacing: 15) {
                                               Image("alone")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("8")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("Left Alone")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Michael Brown")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                           
                                           // Book 9
                                           HStack(spacing: 15) {
                                               Image("detective")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("9")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("The Detective")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Gerry Winston")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                       }
                                       .frame(width: 350)
                                       .padding(.horizontal)
                                       
                                       // fourth section - Next 3 books vertically
                                       VStack(spacing: 20) {
                                           // Book 10
                                           HStack(spacing: 15) {
                                               Image("clouds")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("10")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 40) // Increased width from 30 to 40
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("The Land of Clouds")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Chloe Ellis")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                           
                                           // Book 11
                                           HStack(spacing: 15) {
                                               Image("moon")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("11")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("Secrets of the Moon")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Dark Side")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                           
                                           // Book 12
                                           HStack(spacing: 15) {
                                               Image("planet")
                                                   .resizable()
                                                   .scaledToFit()
                                                   .frame(width: 60, height: 80)
                                                   .cornerRadius(8)
                                               
                                               Text("12")
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .fontDesign(.serif)
                                                   .foregroundColor(.white)
                                                   .frame(width: 30)
                                               
                                               VStack(alignment: .leading, spacing: 4) {
                                                   Text("Into Enemy Planet")
                                                       .font(.headline)
                                                       .fontWeight(.medium)
                                                       .foregroundColor(.white)
                                                   
                                                   Text("Jame Austin")
                                                       .font(.subheadline)
                                                       .foregroundColor(.gray)
                                               }
                                               
                                               Spacer()
                                           }
                                       }
                                       .frame(width: 350)
                                       .padding(.horizontal)
                                   }
                               }
                               .frame(height: 320)
                               .background(Color.gray.opacity(0.2))
                               .cornerRadius(15)
                               .padding(.horizontal)
                           }
                       }
                       
                       
                       // Kids & Young Adult
                       VStack(alignment: .leading, spacing: 15) {
                           HStack {
                               Text("Kids & Young Adult")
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
                           
                           // kids and young adult
                           VStack(spacing: 10) {
                               ScrollView(.horizontal, showsIndicators: false) {
                                   HStack(spacing: 0) {
                                       Image("space")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("batman")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("ironman")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("elephant")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("wolf")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("cat")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("dog")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("mirror")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("storybook")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("doodle")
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
                       }
                       
                       
                       // non fiction
                       VStack(alignment: .leading, spacing: 15) {
                           HStack {
                               Text("Fiction & Literature")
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
                                       Image("galaxy")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("cape")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("eagle")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("water")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("fantasy")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("watch")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("glass")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("fate")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("nature")
                                           .resizable()
                                           .scaledToFit()
                                           .frame(width: 200, height: 260)
                                           .cornerRadius(10)
                                       
                                       Image("morris")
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
                       }

                       HStack {
                           Text("Terms and Conditions")
                               .font(.headline)
                               .foregroundColor(.gray)
                               .padding(.horizontal)
                           
                           Image(systemName: "chevron.right")
                               .font(.subheadline)
                               .foregroundColor(.gray)
                               .padding(.horizontal, -20)
                       }
                       // Add some bottom padding
                       Spacer(minLength: 100)
                   }
                }
               .padding(.top, -5)
               .navigationBarTitleDisplayMode(.inline)
               .background(Color.black)
               .navigationBarHidden(false)
               .toolbar {
                   ToolbarItem(placement: .principal) {
                       if scrollOffset < -50 {
                           Text("Book Store")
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
}

#Preview {
    BookStore()
        .preferredColorScheme(.dark)
}
