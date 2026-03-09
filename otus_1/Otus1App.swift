//
//  Otus1App.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 08.02.2026.
//

import SwiftUI

@main
struct Otus1App: App {

    private let rootViewModel: RootTabViewModel = .init()
    @StateObject private var state: AppState = .init()

    var body: some Scene {
        WindowGroup {
            RootTabView(viewModel: rootViewModel)
                .environmentObject(state)
        }
    }
}
