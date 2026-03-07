//
//  ThirdScreen.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 07.03.2026.
//


import SwiftUI

struct ThirdScreen: View {
    var test = "SimpleScreenView3"
    @State private var isModalPresented = false
    
    var body: some View {
        ZStack {
                Color.green.ignoresSafeArea()
                VStack {
                    Button("Open modal") {
                        isModalPresented = true // Устанавливаем true при нажатии
                    }
                    .buttonStyle(.glassProminent)
                }
            }
            .navigationTitle(test)
            .sheet(isPresented: $isModalPresented) {
                // Содержимое модального окна
                Text("This is modal window!")
                // Передаем EnvironmentObject если нужно
            }
    }
}
