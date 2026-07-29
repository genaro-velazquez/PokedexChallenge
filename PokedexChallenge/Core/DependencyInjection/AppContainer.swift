//
//  AppContainer.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

final class AppContainer {

    lazy var networkClient: NetworkClient = {
        URLSessionNetworkClient()
    }()

    lazy var pokemonRemoteDataSource: PokemonRemoteDataSource = {
        DefaultPokemonRemoteDataSource(
            networkClient: networkClient
        )
    }()

    lazy var pokemonRepository: PokemonRepository = {
        DefaultPokemonRepository(
            remoteDataSource: pokemonRemoteDataSource
        )
    }()

    lazy var getPokemonsUseCase: GetPokemonsUseCase = {
        GetPokemonsUseCase(
            repository: pokemonRepository
        )
    }()
    
    @MainActor
    func makePokemonListViewModel() -> PokemonListViewModel {

        PokemonListViewModel(
            getPokemonsUseCase: getPokemonsUseCase
        )

    }
    
    lazy var getPokemonDetailUseCase: GetPokemonDetailUseCase = {
        GetPokemonDetailUseCase(
            repository: pokemonRepository
        )
    }()
    
    @MainActor
    func makePokemonDetailViewModel(
        pokemonID:Int
    ) -> PokemonDetailViewModel {
        PokemonDetailViewModel(
            pokemonID: pokemonID,
            getPokemonDetailUseCase: getPokemonDetailUseCase
        )
    }

}
