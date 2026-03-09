//
//  RootTabViewItem.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 08.02.2026.
//
import SwiftUI

enum RootTabViewItem: Int {
    case screen1
    case screen2
    case screen3
    case screen4

    // MARK: - Properties
    var image: Image {
        switch self {
        case .screen1: Image(systemName: "1.circle")
        case .screen2: Image(systemName: "2.circle")
        case .screen3: Image(systemName: "3.circle")
        case .screen4: Image(systemName: "4.circle")
        }
    }

    var title: String {
        switch self {
        case .screen1: "screen 1"
        case .screen2: "screen 2"
        case .screen3: "screen 3"
        case .screen4: "screen 4"
        }
    }
}
