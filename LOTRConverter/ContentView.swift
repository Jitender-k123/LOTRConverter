//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Jitender Kumar on 16/9/25.
//

import SwiftUI
import TipKit


struct ContentView: View {
    @State var showExchangeInfo: Bool = false
    @State var showSelectCurrency: Bool = false
    
    @State var leftAmount = ""
    @State var rightAmount = ""
    
    @FocusState var leftTyping
    @FocusState var rightTyping
        
    @State var leftCurrency: Currency = {
        if let savedValue = UserDefaults.standard.string(forKey: "leftCurrency"),
           let doubleValue = Double(savedValue),
           let currency = Currency(rawValue: doubleValue) {
            return currency
        }
        return .silverPiece
    }()
    @State var rightCurrency: Currency = {
        if let savedValue = UserDefaults.standard.string(forKey: "rightCurrency"),
           let doubleValue = Double(savedValue),
           let currency = Currency(rawValue: doubleValue) {
            return currency
        }
        return .goldPiece
    }()
    
    let currencyTip = CurrencyTip()
    
    var body: some View {
        ZStack  {
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            
            VStack  {
                Image(leftCurrency.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .padding()
                Text(leftCurrency.name)
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                HStack  {
                    VStack {
                        HStack  {
                            Image(leftCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 33)
                            Text(leftCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showSelectCurrency.toggle()
                        }
                        .popoverTip(currencyTip, arrowEdge: .bottom)
                        TextField("Amount", text: $leftAmount)
                            .textFieldStyle(.roundedBorder)
                            .focused($leftTyping)
                    }
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(Color(.white))
                        .symbolEffect(.pulse, value: 1)
                    VStack {
                        HStack  {
                            Text(rightCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                            Image(rightCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 33)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showSelectCurrency.toggle()
                        }
                        TextField("Amount", text: $rightAmount)
                            .textFieldStyle(.roundedBorder)
                            .focused($rightTyping)
                            .multilineTextAlignment(.trailing)
                    }
                }
                .padding()
                .background(.black.opacity(0.5))
                .clipShape(.capsule)
                .keyboardType(.decimalPad)
                
                Spacer()
                HStack {
                    Spacer()
                    Button {
                        showExchangeInfo.toggle()
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                    
                }
                
                
                
            }
            //                        .border(.blue)
        }
        .task {
            try? Tips.configure()
        }
        .sheet(isPresented: $showExchangeInfo) {
            ExchangeInfo()
        }
        .sheet(isPresented: $showSelectCurrency) {
            SelectCurrency(topCurrency: $leftCurrency, bottomCurrency: $rightCurrency)
        }
        .onChange(of: showExchangeInfo) { oldValue, newValue in
            print("showExchangeInfo is now \(newValue)")
        }
        .onChange(of: rightAmount) {
            if rightTyping {
                leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency) ?? ""
            }
        }
        .onChange(of: rightCurrency) {
            leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency) ?? ""
        }
        .onChange(of: leftAmount) {
            if leftTyping {
                rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency) ?? ""
            }
        }
        .onChange(of: leftCurrency) {
            rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency) ?? ""
        }
        .onTapGesture {
            leftTyping = false
            rightTyping = false
        }
    }
}

#Preview {
    ContentView()
}
