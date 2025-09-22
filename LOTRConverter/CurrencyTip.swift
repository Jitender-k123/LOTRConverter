//
//  Untitled.swift
//  LOTRConverter
//
//  Created by Jitender Kumar on 22/9/25.
//

import TipKit

struct CurrencyTip: Tip {
    var title = Text("Change Currency")
    
    var message: Text? = Text(
        "You can tap the left or right currency to bring up the Select Currency screen."
    )
    
    var image: Image? = Image(systemName: "hand.tap.fill")
}
