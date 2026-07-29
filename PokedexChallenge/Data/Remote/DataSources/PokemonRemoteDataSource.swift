//
//  PokemonRemoteDataSource.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

protocol PokemonRemoteDataSource {

    func fetchPokemons(
        limit: Int,
        offset: Int
    ) async throws -> PokemonListResponseDTO
    
    func fetchPokemonDetail(
        id: Int
    ) async throws -> PokemonDetailDTO

}
