//
//  PegView.swift
//  Wordle
//
//  Created by Jake Ledner on 1/4/26.
//

import SwiftUI

struct PegView: View {
    // MARK: Data in
    let peg: Peg
    var isKeyboard = false
    var isInexact = false
    var isExact = false
    var match: Match? = .nomatch
    
    // MARK: Data owned by me
    let pegShape = RoundedRectangle(cornerRadius: 10)
    
    // MARK: - Body
    var body: some View {
        pegShape
            .contentShape(pegShape)
            .foregroundColor(
                isKeyboard ? .gray(0.9) :
                    match == .exact ? .green :
                        match == .inexact ? .yellow :
                .orange(0.9))
            .aspectRatio(1, contentMode: .fit)
            .overlay {
                Text(peg)
                    .foregroundStyle(.black)
                    .bold()
            }
    }
}

#Preview {
    PegView(peg: "A")
}
