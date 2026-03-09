//
//  UIKitLabel.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 07.03.2026.
//

import SwiftUI
import UIKit

// MARK: - UIViewRepresentable для UILabel
struct UIKitLabel: UIViewRepresentable {
    var text: String
    var textColor: UIColor
    var backgroundColor: UIColor
    var alignment: NSTextAlignment
    var font: UIFont
    
    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.numberOfLines = 0 // Многострочный режим
        label.lineBreakMode = .byWordWrapping
        return label
    }
    
    func updateUIView(_ uiView: UILabel, context: Context) {
        uiView.text = text
        uiView.textColor = textColor
        uiView.backgroundColor = backgroundColor
        uiView.textAlignment = alignment
        uiView.font = font
    }
}
