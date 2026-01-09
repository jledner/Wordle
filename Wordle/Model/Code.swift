//
//  Code.swift
//  Wordle
//
//  Created by Jake Ledner on 1/2/26.
//


import Foundation
import SwiftUI

enum Match {
    case nomatch
    case exact
    case inexact
}

struct Code {
    @Environment(\.words) var words

    var kind: Kind
    var pegs: [Peg] = Array(repeating: Peg.missing, count: 5)
    var numPegs: Int
    
    init(kind: Kind, numPegs: Int) {
        self.kind = kind
        self.numPegs = numPegs
        self.pegs = Array(repeating: Peg.missing, count: numPegs)
    }
    
    enum Kind: Equatable {
        case guess
        case attempt([Match])
        case master
        case unknown
    }
    
    mutating func randomize(from pegChoices: [Peg]) {
        for index in pegs.indices {
            pegs[index] = pegChoices.randomElement() ?? ""
        }
    }
    
    mutating func reset(){
        pegs = Array(repeating: Peg.missing, count: pegs.count)
    }
    
    var matches: [Match]? {
        switch kind {
        case .attempt(let matches): return matches
        default: return nil
        }
    }
    
    func match(against otherCode: Code) -> [Match] {
        var pegsToMatch = otherCode.pegs
        
        let backwardsExactMatches = pegs.indices.reversed().map { index in
            if pegsToMatch.count > index, pegsToMatch[index] == pegs[index] {
                pegsToMatch.remove(at: index)
                return Match.exact
            }
            else {
                return .nomatch
            }
        }
        let exactMatches = Array(backwardsExactMatches.reversed())
        
        return pegs.indices.map { index in
            if exactMatches[index] != .exact, let matchIndex = pegsToMatch.firstIndex(of: pegs[index]) {
                pegsToMatch.remove(at: matchIndex)
                return Match.inexact
            }
            else {
                return exactMatches[index]
            }
        }
    }
}
