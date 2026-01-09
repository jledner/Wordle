//
//  ShakeEffect.swift
//  Wordle
//
//  Created by Jake Ledner on 1/9/26.
//

import SwiftUI

struct ShakeEffect: GeometryEffect {
    var amplitude: CGFloat = 2.5
    var shakesPerUnit: CGFloat = 3
    var animatableData: CGFloat

    func effectValue(size: CGSize) -> ProjectionTransform {
        let translation = amplitude * sin(animatableData * .pi * 2 * shakesPerUnit)
        return ProjectionTransform(CGAffineTransform(translationX: translation, y: 0))
    }
}
