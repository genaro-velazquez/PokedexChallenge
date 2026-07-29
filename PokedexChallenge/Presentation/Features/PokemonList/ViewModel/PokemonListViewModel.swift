//
//  PokemonListViewModel.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation
import Observation

@Observable
@MainActor
final class PokemonListViewModel {
    
    private var currentOffset = 0

    private var isLoadingMore = false

    private var hasMorePages = true

    private(set) var state: PokemonListState = .idle

    private let getPokemonsUseCase: GetPokemonsUseCase

    init(
        getPokemonsUseCase: GetPokemonsUseCase
    ) {
        self.getPokemonsUseCase = getPokemonsUseCase
    }

    func loadPokemons() async {

        state = .loading

        do {

            let pokemons = try await getPokemonsUseCase.execute(
                limit: PaginationConstants.pageSize,
                offset: 0
            )
            
            currentOffset = pokemons.count
            hasMorePages = !pokemons.isEmpty

            state = pokemons.isEmpty
                ? .empty
                : .success(pokemons)

        } catch {

            state = .error(error)

        }
    }
    
    func loadNextPage() async {

        guard !isLoadingMore,
              hasMorePages
        else {
            return
        }

        guard case .success(let currentPokemons) = state else {
            return
        }

        isLoadingMore = true

        defer {
            isLoadingMore = false
        }

        do {

            let newPokemons = try await getPokemonsUseCase.execute(
                limit: PaginationConstants.pageSize,
                offset: currentOffset + PaginationConstants.pageSize
            )

            currentOffset += newPokemons.count
            hasMorePages = !newPokemons.isEmpty

            state = .success(
                currentPokemons + newPokemons
            )

        } catch {

            print(error)

        }

    }
}
