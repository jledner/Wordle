//
//  UIExtensions.swift
//  Wordle
//
//  Created by Jake Ledner on 1/8/26.
//

import SwiftUI


extension Color {
    static func gray(_ brightness: CGFloat) -> Color {
        return Color(hue: 148/360, saturation: 0, brightness: brightness)
    }
}

extension Color {
    static func orange(_ brightness: CGFloat) -> Color {
        return Color(hue: 25/360, saturation: 300/400, brightness: brightness, opacity: 0.7)
    }
}

extension Animation {
    static let wordle: Animation = .easeInOut(duration: 3.5)
    static let guess: Animation = .snappy(duration: 3.5)
    static let restart: Animation = .bouncy(duration: 3.5)
    static let selection: Animation = .wordle
}

extension AnyTransition {
    static let pegChooser = AnyTransition.offset(x: 0, y: 400)
    static let exitRight = AnyTransition.offset(x: 400, y: 0)
    static func attempt(_ isOver: Bool) -> AnyTransition {
        AnyTransition.asymmetric(
            insertion: isOver ? .opacity : .move(edge: .top),
            removal: .move(edge: .trailing)
        )
    }
    static let guess = AnyTransition.asymmetric(insertion: .move(edge: .top), removal: .exitRight)
    static let gameEnded = AnyTransition.asymmetric(insertion: .scale, removal: .exitRight)
}
