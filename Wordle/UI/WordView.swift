//
//  WordView.swift
//  Wordle
//
//  Created by Jake Ledner on 1/2/26.
//

import Foundation
import SwiftUI

struct WordView<AncillaryView>: View where AncillaryView: View {
    
    // MARK: Data in
    let code: Code
    
    var matches: [Match]? {
        return code.matches
    }
    
    // MARK: Data shared by me
    @Binding var selection: Int

    // MARK: Data In (sort of) Function
    @ViewBuilder let ancillaryView: () -> AncillaryView
    
    // MARK: Data Owned By Me
    @Namespace private var selectionNamespace

    init(code: Code,selection: Binding<Int> = .constant(-1), @ViewBuilder ancillaryView: @escaping () -> AncillaryView = { EmptyView() }) {
        self.code = code
        self._selection = selection
        self.ancillaryView = ancillaryView
    }
    
    // MARK: - Body
    var body: some View {
        HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                PegView(peg: code.pegs[index], match: matches?[index])
                    .padding(Selection.border)
                    .background {
                        Group {
                            if code.kind == .guess, selection == index {
                                Selection.shape
                                    .foregroundStyle(Selection.color)
                                    .matchedGeometryEffect(id: "selection", in: selectionNamespace)
                            }
                        }
                        .animation(.selection, value: selection)
                    }
                    .onTapGesture {
                        if code.kind == .guess {
                            selection = index
                        }
                    }
            }
            Color.clear.aspectRatio(1, contentMode: .fit)
                .overlay {
                    ancillaryView()
                }
        }
    }
}


fileprivate struct Selection {
    static let border: CGFloat = 5
    static let cornerRadius: CGFloat = 10
    static let color: Color = Color.gray(0.85)
    static let shape = RoundedRectangle(cornerRadius: cornerRadius)
}

#Preview {
    WordView(code: Code(kind: .guess, numPegs: 6))
}
