//
//  PegChooser.swift
//  CodeBreaker
//
//  Created by Jake Ledner on 12/30/25.
//

import SwiftUI

struct PegChooser: View {
    
    // MARK: Data In
    let choices: [Peg]
    
    // MARK: Data Out Function
    let onChoose: ((Peg) -> Void)?
    let onDelete: (() -> Void)
    
    // MARK: - Body
    
    var body: some View {
        
        keyboardRow(choices: choices, indices: choices.indices.filter { $0 < 10 }, onChoose: onChoose, hasButton: false, onDelete: onDelete)
        keyboardRow(choices: choices, indices: choices.indices.filter { $0 >= 10 && $0 < 19 }, onChoose: onChoose, hasButton: false, onDelete: onDelete)
            .offset(x: 20, y: 0)
        keyboardRow(choices: choices, indices: choices.indices.filter { $0 >= 19 }, onChoose: onChoose, hasButton: true, onDelete: onDelete)
                .offset(x: 35, y: 0)
    }
}


func keyboardRow (choices: [Peg], indices: [Int], onChoose: ((Peg) -> Void)?, hasButton: Bool = false, onDelete: @escaping () -> Void) -> some View {
    
    var deleteButton: some View {
        Button {
            onDelete()
        } label: {
            Image(systemName: "delete.left")
                .padding(.leading, 10)
        }
    }
    
    return LazyVGrid(columns: (0..<10).map { _ in GridItem(spacing: 0)}, spacing: 10) {
        ForEach(indices, id: \.self) { index in
            Button {
                onChoose?(choices[index])
            } label: {
                PegView(peg: choices[index], isKeyboard: true)
                    .scaledToFit()
                    .padding(2)
            }
        }
        if hasButton {
            deleteButton
        }
    }
}


