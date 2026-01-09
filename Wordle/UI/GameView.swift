//
//  ContentView.swift
//  Wordle
//
//  Created by Jake Ledner on 1/2/26.
//

import SwiftUI

struct GameView: View {
    // MARK: Data in
    @Environment(\.words) var words
    @State private var selection: Int = 0
    @State private var showingSettings = false
    @State private var numPegs: Int = 5
    
    // MARK: Data Owned By Me
    @State private var game: Wordle = Wordle(numPegs: 5)
    @Namespace private var gameNamespace
    @State var isRestarting: Bool = false
    @State private var showConfetti = false
    @State private var isInvalid = false

    var body: some View {
        NavigationStack() {
            VStack {
                if !game.isOver || isRestarting {
                    WordView(code: game.guess, selection: $selection) {
                        guessButton
                    }
                    .animation(nil, value: game.attempts.count)
                    .modifier(ShakeEffect(animatableData: isInvalid ? 1 : 0))
                }
                ScrollView {
                    attemptsList
                    Rectangle()
                        .foregroundStyle(.clear)
                }
                .transaction { transaction in
                    if game.attempts.isEmpty {
                        transaction.animation = nil
                    }
                }

            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                settingsButton
            }
            .transaction { transaction in
                if game.isOver {
                    transaction.animation = nil
                }
            }
            .displayConfetti(isActive: $showConfetti)
            VStack {
                if !game.isOver {
                    keyboard
                        .transition(.pegChooser)
                }
                else {
                    gameEnded
                }
                restartGame
            }
        }
        .padding()
        .onChange(of: words.count) { _, newCount in
            guard newCount > 0 else { return }
            game.restartGame(with: numPegs)
        }
        .sheet(isPresented: $showingSettings) {
            wordLength
        }
        .onChange(of: game.isOver) { oldValue, newValue in
            if (game.attempts.count < 5) {
                showConfetti = newValue
            }
        }
    }

    var attemptsList: some View {
        ForEach(game.attempts.indices.reversed(), id: \.self) { index in
            WordView(code: game.attempts[index])
                .transition(.attempt(game.isOver))
        }
    }
    
    var keyboard: some View {
        PegChooser(choices: game.pegChoices, onChoose: changePegAtSelection, onDelete: resetPegAtSelection)
            .padding(.bottom)
    }
    
    func changePegAtSelection(to peg: Peg) {
        game.setGuessPeg(peg, at: selection)
        selection = (selection + 1) % game.masterWord.pegs.count
    }
    
    func resetPegAtSelection() {
        selection = (selection - 1)
        if selection < 0 {
            selection += game.masterWord.pegs.count
        }
        game.setGuessPeg(Peg.missing, at: selection)
    }
    
    var gameEnded: some View {
        VStack {
            if (game.attempts.count > 5) {
                youLose
            }
            else {
                youWin
            }
        }
        .transition(.gameEnded)
    }
    
    var youWin: some View {
        VStack(spacing: 20) {
            Text("YOU WIN!")
                .font(.system(size: 60, weight: .heavy))
                .foregroundColor(.green)
                .shadow(radius: 2)
                .padding(.bottom, 20)
        }
    }
    
    var youLose: some View {
        VStack(spacing: 20) {
            Text("YOU LOSE!")
                .font(.system(size: 60, weight: .heavy))
                .foregroundColor(.red)
                .shadow(radius: 2)
                .padding(.bottom, 20)
        }
    }
    
    var guessButton: some View {
        Button("Guess") {
            withAnimation(.guess) {
                isInvalid = game.attemptGuess()
                selection = 0
            }
            isInvalid = false
        }
        .frame(width: 50)
    }
    
    var settingsButton: some View {
        Button {
            showingSettings = true
        } label: {
            Image(systemName: "gear")
        }
    }
    
    var restartGame: some View {
        Button("Restart Game") {
            withAnimation(.restart){
                isRestarting = true
            } completion: {
                withAnimation(.restart) {
                    game.restartGame(with: numPegs)
                    selection = 0
                    isRestarting = false
                }
            }
        }
    }
    
    var wordLength: some View {
        NavigationStack {
            HStack {
                ForEach(3..<7) { index in
                    Button("\(index)") {
                        numPegs = index
                        showingSettings = false
                    }
                    .frame(width: 60, height: 60)
                    .buttonStyle(.bordered)
                    .font(.system(size: 28))
                    .clipShape(Circle())
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Word Length")
                        .font(.title3)
                }
                ToolbarItem(placement: .topBarLeading) {
                    Button { showingSettings = false }
                    label: {
                        Image(systemName: "chevron.left")
                    }
                }
            }
        }
        .presentationDetents([.height(200)])

    }
}

#Preview {
    GameView()
}
