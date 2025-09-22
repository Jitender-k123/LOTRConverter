//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Jitender Kumar on 17/9/25.
//

import SwiftUI

struct IconGrid: View {
    @Binding var selectedCurrency: Currency
    
    var body: some View {
        
        LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]) {
            ForEach(Currency.allCases) { currency in
                if selectedCurrency == currency {
                    CurrencyIcon(currencyImage: currency.image,
                                 currencyName: currency.name)
                    .shadow(color: .black, radius: 10)
                    .overlay(RoundedRectangle(cornerRadius: 10)
                        .stroke(style: StrokeStyle(lineWidth: 3))
                        .opacity(0.5))
                    
                } else {
                    CurrencyIcon(currencyImage: currency.image,
                                 currencyName: currency.name)
                    .onTapGesture {
                        self.selectedCurrency = currency
                    }
                }
            }
        }
    }
               
}

                
#Preview {
    @Previewable @State var selectedCurrency: Currency = .silverPiece
    IconGrid(selectedCurrency: $selectedCurrency)
}
