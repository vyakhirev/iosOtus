//
//  AppState.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 08.02.2026.
//

import Combine

final class AppState: ObservableObject {

    @Published var selectedFlow = RootTabViewItem.screen1

    let flows: [RootTabViewItem] = [
        .screen1,
        .screen2,
        .screen3,
        .screen4,
    ]
}
