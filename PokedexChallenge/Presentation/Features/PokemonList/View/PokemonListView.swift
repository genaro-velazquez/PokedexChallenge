//
//  PokemonListView.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import SwiftUI

struct PokemonListView: View {
    
    let appContainer: AppContainer
    
    @State
    private var path = NavigationPath()

    @Bindable
    var viewModel: PokemonListViewModel

    var body: some View {
        NavigationStack(path: $path) {

            content
                .navigationTitle("Pokédex")
                .navigationBarTitleDisplayMode(.large)
                .navigationDestination(
                    for: NavigationDestination.self
                ) { destination in

                    switch destination {

                    case .pokemonDetail(let id):
                        PokemonDetailView(
                            viewModel: appContainer.makePokemonDetailViewModel(
                                pokemonID: id
                            )
                        )
                    }
                }
        }
        .task {
            await viewModel.loadPokemons()
        }
        .refreshable {

            await viewModel.loadPokemons()

        }

    }
}

private extension PokemonListView {

    @ViewBuilder
    var content: some View {

        switch viewModel.state {

        case .idle:
            Color.clear

        case .loading:
            loadingView

        case .success(let pokemons):
            successView(pokemons)

        case .empty:
            emptyView

        case .error(let error):
            errorView(error)

        }
    }

    private var loadingView: some View {
        ProgressView()
    }

    private func successView(_ pokemons: [Pokemon]) -> some View {
        List(pokemons) { pokemon in

            NavigationLink(
                value: NavigationDestination.pokemonDetail(
                    id: pokemon.id
                )
            ) {

                PokemonRow(
                    pokemon: pokemon
                )

            }
            .onAppear {
                    if pokemon == pokemons.last {
                        Task {
                            await viewModel.loadNextPage()
                        }
                    }
                }
        }
    }

    private var emptyView: some View {
        Text("No Pokémon found")
    }

    private func errorView(_ error: Error) -> some View {
        Text(error.localizedDescription)
    }
}
