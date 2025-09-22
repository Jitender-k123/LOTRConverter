//
//  Currency.swift
//  LOTRConverter
//
//  Created by Jitender Kumar on 18/9/25.
//

import SwiftUI

enum Currency: Double, CaseIterable, Identifiable {
    
    case copperPenny = 6400
    case silverPenny = 64
    case silverPiece = 16
    case goldPenny = 4
    case goldPiece = 1
    case indiaGold = 2
    
    var id: Currency { self }
    
    var image: ImageResource {
        switch self {
        case .copperPenny:
                .copperpenny
        case .silverPenny:
                .silverpenny
            case .silverPiece:
                .silverpiece
        case .goldPenny:
                .goldpenny
        case .goldPiece:
                .goldpiece
        case .indiaGold:
                .indiagold
        }
    }
    
    var name: String {
        switch self {
        case .copperPenny:
            "Copper Penny"
        case .silverPenny:
            "Silver Penny"
        case .silverPiece:
            "Silver Piece"
        case .goldPenny:
            "Gold Penny"
        case .goldPiece:
            "Gold Piece"
        case .indiaGold:
            "India Gold"
        }
    }
    
    func convert(_ amountString: String, to: Currency) -> String? {
        guard let doubleAmount = Double(amountString) else { return "" }
        
       let convertedAmount = (doubleAmount / self.rawValue) * to.rawValue
        
        if convertedAmount.isFinite {
            return String(format: "%.2f", convertedAmount)
        }
        
        return ""
    }

}
