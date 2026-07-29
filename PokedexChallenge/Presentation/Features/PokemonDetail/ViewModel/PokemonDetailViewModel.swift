//
//  PokemonDetailViewModel.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Observation

@Observable
@MainActor
final class PokemonDetailViewModel {

    private(set) var state: PokemonDetailState = .idle

    private let pokemonID: Int
    private let getPokemonDetailUseCase: GetPokemonDetailUseCase

    init(
        pokemonID: Int,
        getPokemonDetailUseCase: GetPokemonDetailUseCase
    ) {
        self.pokemonID = pokemonID
        self.getPokemonDetailUseCase = getPokemonDetailUseCase
    }

    func loadPokemon() async {

        state = .loading

        do {

            let pokemon = try await getPokemonDetailUseCase.execute(
                id: pokemonID
            )

            state = .success(pokemon)

        } catch {

            state = .error(error)

        }

    }

}
