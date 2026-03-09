//
//  RootTabViewModel.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 07.03.2026.
//

import Foundation
import Combine

final class RootTabViewModel: ObservableObject {

    init() {
        print("init RootTabViewModel")
        binds()
    }

    deinit {
        print("deinit RootTabViewModel")
    }


    private func binds() {
        // здесь можно добавить подписки на свойства
    }

}
