//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Jitender Kumar on 17/9/25.
//

import SwiftUI

struct SelectCurrency: View {
    @Environment(\.dismiss) var dismiss
    
    @Binding var topCurrency: Currency
    @Binding var bottomCurrency: Currency
    
    var body: some View {
        ZStack {
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack {
                Text("Select the Currency you are starting with: ")
                    .fontWeight(.bold)
                IconGrid(selectedCurrency: $topCurrency)
                
                Text("Select the Currency you wouldlike to convert to: ")
                    .fontWeight(.bold)
                IconGrid(selectedCurrency: $bottomCurrency)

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
            .padding()
            .multilineTextAlignment(.center)
            .onChange(of: topCurrency) { _, newValue in
                UserDefaults.standard.set(newValue.rawValue, forKey: "leftCurrency")
            }
            .onChange(of: bottomCurrency) { _, newValue in
                UserDefaults.standard.set(newValue.rawValue, forKey: "rightCurrency")
            }
            .onTapGesture {
                print("SelectedCurrency top currency: \(topCurrency)")
                print("SelectedCurrency bottom currency: \(bottomCurrency)")
            }
            

        }
    }
}

                
#Preview {
    @Previewable @State var topCurrency: Currency = .silverPiece
    @Previewable @State var bottomCurrency: Currency = .goldPenny
    
    SelectCurrency(topCurrency: $topCurrency, bottomCurrency: $bottomCurrency)
}
