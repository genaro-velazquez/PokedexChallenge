//
//  ContentView.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import SwiftUI
import SwiftData


struct RootView: View {

    let appContainer: AppContainer

    var body: some View {

        PokemonListView(
            appContainer: appContainer,
            viewModel: appContainer.makePokemonListViewModel()
        )

    }
}

