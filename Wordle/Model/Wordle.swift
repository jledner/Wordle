//
//  Wordle.swift
//  Wordle
//
//  Created by Jake Ledner on 1/2/26.
//

import Foundation
import UIKit
import SwiftUI

typealias Peg = String

struct Wordle {
    @Environment(\.words) var words
    var masterWord: Code
    var guess: Code
    var attempts: [Code] = []
    var pegChoices: [Peg]
    
    var isOver: Bool {
        attempts.last?.pegs == masterWord.pegs || attempts.count > 5
    }
    
    init(numPegs: Int) {
        masterWord = Code(kind: .master, numPegs: numPegs)
        guess = Code(kind: .guess, numPegs: numPegs)
        pegChoices = "QWERTYUIOPASDFGHJKLZXCVBNM".map { String($0) }
        masterWord.pegs = generateNewWord(with: numPegs)
        print(masterWord.pegs)
     }
    
    mutating func restartGame(with numPegs: Int) {
        masterWord = Code(kind: .master, numPegs: numPegs)
        guess = Code(kind: .guess, numPegs: numPegs)
        masterWord.pegs = generateNewWord(with: numPegs)
        attempts.removeAll()
        guess.reset()
    }
    
    mutating func attemptGuess() -> Bool {
        var attempt = guess
        let alreadyAttempted = attempts.first(where: {$0.pegs == attempt.pegs})
        
        if alreadyAttempted == nil, !attempt.pegs.contains(Peg.missing) {
            attempt.kind = .attempt(guess.match(against: masterWord))
            attempts.append(attempt)
            guess.reset()
            return false
        }
        else {
            return true
        }
    }
    
    mutating func generateNewWord(with numPegs: Int) -> [Peg] {
        let newWord = words.random(length: numPegs) ?? "ERROR"
        print(newWord)
        return newWord.map { String($0) }
    }
    
    mutating func changeGuessPeg(at index: Int) {
        let existingPeg = guess.pegs[index]
        if let indexOfExistingPegInPegChoicesArray = pegChoices.firstIndex(of: existingPeg) {
            let newPeg = pegChoices[(indexOfExistingPegInPegChoicesArray + 1) % pegChoices.count]
            guess.pegs[index] = newPeg
        }
        else {
            guess.pegs[index] = pegChoices.first ?? Peg.missing
        }
    }
    
    mutating func setGuessPeg(_ peg: Peg, at index: Int){
        guard guess.pegs.indices.contains(index) else { return }
        guess.pegs[index] = peg
    }
}

enum Kind : Equatable {
    case guess
    case attempt([Match])
    case master(isHidden: Bool)
    case unknown
}

extension String {
    static let missing = ""
}
