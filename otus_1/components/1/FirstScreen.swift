//
//  SimpleScreenView1.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 08.02.2026.
//

import SwiftUI

struct FirstScreen: View {
    var test = "SimpleScreenView1"
    @EnvironmentObject var state: AppState
    var body: some View {
        ZStack {
            Color.green.ignoresSafeArea()
            VStack {
                Button("Open second tab") {
                    state.selectedFlow = .screen2
                }
                .buttonStyle(.glassProminent)
            }
        }
        .navigationTitle(test)
    }
}
