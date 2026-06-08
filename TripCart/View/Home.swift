//
//  Home.swift
//  TripCart
//
//  Created by Anto iOS MacBook Pro
//

import SwiftUI

struct Home: View {
    var body: some View {
        ZStack{
            
            Color.white.ignoresSafeArea()
            
            ScrollView(.vertical){
                VStack(alignment: .leading, spacing: 20){
                    header
                    VStack(alignment: .leading){
                        Text("Hi Maji")
                            .foregroundColor(.gray)
                        
                        Text("Where do you wanna go?")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                    }
                    //Trip cart
                    GeometryReader(content: { proxy in
                        let size = proxy.size
                        
                        ScrollView(.horizontal){
                            HStack(spacing: 10, content: {
                                ForEach(tripList) { card in
                                    
                                    GeometryReader(content: { geometry in
                                        let cardSize = geometry.size
                                        let minX = min(geometry.frame(in: .scrollView).minX * 1.4, geometry.size.width * 1.4)
                                        
                                        Image(card.image)
                                            .resizable()
                                            .aspectRatio(contentMode: .fill)
                                            .offset(x: -minX)
                                            .frame(width: cardSize.width * 2.5)
                                            .frame(width: cardSize.width, height: cardSize.height)
                                            .overlay(content: {
                                                OverlayView(card: card)
                                            })
                                            .clipShape(.rect(cornerRadius: 20))
                                            .shadow(color: .black.opacity(0.15), radius: 8, x: 5, y: 10)
                                        
                                    })
                                    .frame(width: size.width - 60, height: size.height - 50)
                                    .scrollTransition(.interactive, axis: .horizontal) { view, phase in
                                        view.scaleEffect(phase.isIdentity ? 1 : 0.95)
                                    }
                                }
                            })
                            .padding(20)
                            .scrollTargetLayout()
                            .frame(height: size.height, alignment: .top)
                        }
                        .scrollTargetBehavior(.viewAligned)
                        .scrollIndicators(.hidden)
                        
                    })
                    .frame(height: 580)
                    .padding(.horizontal, -15)
                    .padding(.top, 10)
                }
                .padding()
            }
        }
    }
    var header: some View {
        HStack(spacing: 20) {
            Image(systemName: "line.3.horizontal")
                .font(.title)
            
            HStack{
                Image(systemName: "map")
                Text("Chennai, india")
            }
            .opacity(0.5)
            
            Spacer()
            
            Image("boy")
                .resizable()
                .scaledToFill()
                .frame(width: 45)
                .clipShape(Circle())
        }
       
    }
    
    @ViewBuilder
    func OverlayView(card: CartModel) -> some View {
        ZStack(alignment: .bottomLeading, content: {
            LinearGradient(colors: [.clear, .clear, .clear, .black.opacity(0.1), .black.opacity(0.5), .black], startPoint: .top, endPoint: .bottom)
            
            VStack(alignment: .leading, spacing: 4, content: {
                Text("\(card.title)")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("\(card.subTitle)")
                    .font(.subheadline)
                    .fontWeight(.light)
            })
            .foregroundColor(.white)
            .padding()
        })
    }
}

#Preview {
    ContentView()
}


