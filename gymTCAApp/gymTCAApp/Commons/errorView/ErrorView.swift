//
//  errorView.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 31/07/25.
//

import SwiftUI
import ComposableArchitecture

struct ErrorView: View {
    let title: String
    let type: ErrorType
    let reTryAction: () -> Void
    var body: some View {
        VStack() {
            Spacer()
            Image(systemName: type.icon)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .foregroundStyle(type.color)
                .frame(width: 100, height: 100)
            Text(title)
                .font(.largeTitle)
            Spacer()
            HStack {
                Text("Retray")
                    .font(.title2)
                    .padding(.horizontal, 40)
                    .padding(.vertical)
                    .background{
                        Capsule()
                            .stroke(.black, lineWidth: 3)
                    }
                    .onTapGesture {
                        reTryAction()
                    }
                Spacer()
                Text("Dissmiss")
                    .font(.title2)
                    .padding(.horizontal, 40)
                    .padding(.vertical)
                    .background{
                        Capsule()
                            .stroke(.black, lineWidth: 3)
                    }
            }
            .padding(.horizontal, 16)
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal)
        .background(.white.opacity(0.25))
    }
}

#Preview {
//    ErrorView(title: "Error example", type: .success, reTryAction: .)
//    errorView(title: "Error example", type: .success, store: Store(initialState: ErrorViewReducer.State(), reducer: {
//        ErrorViewReducer()
//    }))
}
