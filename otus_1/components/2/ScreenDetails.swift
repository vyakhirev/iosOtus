//
//  SimpleScreenViewDetail.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 08.02.2026.
//


import SwiftUI

struct ScreenDetails: View {
    var test = "ScreenDetails"
    
    var name: String
    init(test: String = "ScreenDetails", name: String) {
        self.name = name
    }
    
    var body: some View {
        ZStack {
            Color.red.ignoresSafeArea()
            Text("Detail screen \(name)")
        }
        .navigationTitle(test)
    }
}
