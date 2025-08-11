//
//  SquareItem.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 29/07/25.
//

import SwiftUI

struct SquareItem: View {
    let title: String
    let textBody: String
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(title)
                    .font(.system(size: 20))
                Text(textBody)
                    .font(.system(size: 24))
                    .bold()
            }
            .foregroundStyle(.white)
            .padding(24)
            Spacer()
        }
        .background(.mainItmeBackground)
        .cornerRadius(12)
        
    }
}

#Preview {
    SquareItem(title: "Example", textBody: "5")
}
