//
//  File.swift
//  LOTRConverter
//
//  Created by Jitender Kumar on 17/9/25.
//

import SwiftUI

struct ExchangeRate: View {
    let leftImage: ImageResource
    let exchangeRate: String
    let rightImage: ImageResource
    
    var body: some View {
        HStack  {
            Image(leftImage)
                .resizable()
                .scaledToFit()
                .frame(height: 33)
            
            Text(exchangeRate)
            
            Image(rightImage)
                .resizable()
                .scaledToFit()
                .frame(height: 33)
        }
    }
}

                
#Preview {
    ExchangeRate(leftImage: .silverpiece, exchangeRate: "1 Silver Piece = 4 Gold Pennies", rightImage: .silverpenny)
}
