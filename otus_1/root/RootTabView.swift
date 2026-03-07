//
//  RootTabView.swift
//  otus_1
//
//  Created by Vyahirev.Mihail on 08.02.2026.
//

import SwiftUI

struct RootTabView: View {
    @EnvironmentObject var state: AppState
    @ObservedObject var viewModel: RootTabViewModel

    var body: some View {
        TabView(selection: $state.selectedFlow) {
            ForEach(state.flows, id: \.self) { flow in
                Group {
                    switch flow {
                    case .screen1:
                        NavigationView {
                            FirstScreen()
                        }

                    case .screen2:
                        NavigationView {
                            SecondListScreen(detailedScreenId: "")
                        }

                    case .screen3:
                        NavigationView {
                            ThirdScreen()
                        }

                    case .screen4:
                        NavigationView {
                            FourthScreen()
                        }
                    }
                }
                .tabItem {
                    flow.image
                    Text(flow.title)
                }
                .tag(flow)

            }
        }
    }
}
