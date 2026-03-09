//
//  SecondListScreen.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 09.02.2026.
//

import SwiftUI

struct SecondListScreen: View {
    let test = "SecondListScreen"
    let items = [
        Fruit(name: "Яблоко"), Fruit(name: "Банан"),
        Fruit(name: "Манго"), Fruit(name: "Манго"),
    ]

    var detailedScreenId: String = ""

    init(detailedScreenId: String) {
        self.detailedScreenId = detailedScreenId
        print(detailedScreenId)
    }

    var body: some View {
        NavigationView {
            List {
                ForEach(items, id: \.self) { item in
                    NavigationLink(item.name) {
                        ScreenDetails(
                            name: "\(item.name) \(item.id.uuidString)"
                        )
                    }
                }
                .navigationTitle(test)
                .navigationBarTitleDisplayMode(.large)
            }
        }
    }
}

struct Fruit: Identifiable, Hashable {
    let id = UUID()  // Уникальный идентификатор
    let name: String
}
