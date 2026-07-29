//
//  DefaultPokemonRemoteDataSource.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

final class DefaultPokemonRemoteDataSource: PokemonRemoteDataSource {
    
    private let networkClient: NetworkClient
    
    init(networkClient: NetworkClient) {
        self.networkClient = networkClient
    }
    
    func fetchPokemons(
        limit: Int,
        offset: Int
    ) async throws -> PokemonListResponseDTO {
        
        try await networkClient.send(
            endpoint: PokemonEndpoint.list(
                limit: limit,
                offset: offset
            )
        )
    }
    
    func fetchPokemonDetail(
        id: Int
    ) async throws -> PokemonDetailDTO{
        try await networkClient.send(
            endpoint: PokemonEndpoint.detail(id: id)
        )
    }

}
