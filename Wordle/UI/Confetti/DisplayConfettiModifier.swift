//
//  DisplayConfettiModifier.swift
//  Wordle
//
//  Created by Jake Ledner on 1/8/26.
//
import SwiftUI

struct DisplayConfettiModifier: ViewModifier {
    @Binding var isActive: Bool
    @State private var opacity = 1.0

    private let animationTime = 0.2
    private let fadeTime = 1.6

    func body(content: Content) -> some View {
        content
            .overlay(
                Group {
                    if isActive {
                        ConfettiContainerView()
                            .opacity(opacity)
                    }
                }
            )
            .sensoryFeedback(.success, trigger: isActive)
            .task(id: isActive) {
                guard isActive else { return }
                await runSequence()
            }
    }

    private func runSequence() async {
        opacity = 1

        do {
            try await Task.sleep(nanoseconds: UInt64(animationTime * 1_000_000_000))

            withAnimation(.easeOut(duration: fadeTime)) {
                opacity = 0
            }

            try await Task.sleep(nanoseconds: UInt64(fadeTime * 1_000_000_000))

            isActive = false
        } catch { }
    }
}

extension View {
    func displayConfetti(isActive: Binding<Bool>) -> some View {
        modifier(DisplayConfettiModifier(isActive: isActive))
    }
}
