//
//  ExchangeInfo.swift
//  LOTRConverter
//
//  Created by Jitender Kumar on 17/9/25.
//

import SwiftUI

struct ExchangeInfo: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Image(.parchment)
            .resizable()
            .ignoresSafeArea()
            .background(Color.brown)
            
            VStack {
                Text("Exchange Rates")
                    .font(.largeTitle)
                    .tracking(3)
                Text("Here at the Prancing Pony, we are happy to offer you a place where you can exchange all the known currencies in the entire world except one. We used to take Brandy Bucks, but after finding out that it was a person instead of a piece of paper, we realized it had no value to us. Below is a simple guide to our currency exchange rates:")
                    .font(.title3)
                    .padding()
                
                ExchangeRate(leftImage: .goldpiece, exchangeRate: "1 Gold Piece = 4 Gold Pennies", rightImage: .goldpenny)
                ExchangeRate(leftImage: .goldpenny, exchangeRate: "1 Gold Piece = 4 Gold Pennies", rightImage: .silverpiece)
                ExchangeRate(leftImage: .silverpiece, exchangeRate: "1 Silver Piece = 4 Silver Pennies", rightImage: .silverpenny)
                ExchangeRate(leftImage: .silverpenny, exchangeRate: "1 Gold Piece = 100 Copper Pennies", rightImage: .copperpenny)

                Button("Done") {
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle(radius: 10))
                .tint(Color.brown.mix(with: Color.black, by: 0.2))
                .font(Font.largeTitle)
                .padding()
                .foregroundStyle(.white)
            }
        }
        .foregroundStyle(.black)
    }
}

#Preview {
    ExchangeInfo()
}

