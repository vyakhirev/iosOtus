//
//  FourthsScreen.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 07.03.2026.
//

import SwiftUI

struct FourthScreen: View {
    var test = "FourthScreen"
    @EnvironmentObject var state: AppState
    @State private var isModalPresented = false
    @State private var labelText = "Привет из UIKit!"

    var body: some View {
        ZStack {
            Color.green.ignoresSafeArea()

            VStack(spacing: 20) {
                Button("Open modal") {
                    isModalPresented = true
                }
                .buttonStyle(.glassProminent)

                UIKitLabel(
                    text: labelText,
                    textColor: .white,
                    backgroundColor: .systemBlue,
                    alignment: .center,
                    font: .systemFont(ofSize: 20, weight: .bold)
                )
                .frame(height: 100)
                .cornerRadius(10)
                .padding(.horizontal)

                Button("Изменить текст UILabel") {
                    labelText =
                        "Текст обновлен: \(Date().formatted(date: .omitted, time: .standard))"
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle(test)
        .sheet(isPresented: $isModalPresented) {
        }
    }
}
