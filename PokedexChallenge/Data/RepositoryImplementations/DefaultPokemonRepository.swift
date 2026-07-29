
//
//  DefaultPokemonRepository.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

final class DefaultPokemonRepository: PokemonRepository {

    private let remoteDataSource: PokemonRemoteDataSource
    private let pokemonMapper: PokemonMapper
    private let pokemonDetailMapper: PokemonDetailMapper


    init(
        remoteDataSource: PokemonRemoteDataSource,
        pokemonMapper: PokemonMapper = PokemonMapper(),
        pokemonDetailMapper: PokemonDetailMapper = PokemonDetailMapper()
    ) {
        self.remoteDataSource = remoteDataSource
        self.pokemonMapper = pokemonMapper
        self.pokemonDetailMapper = pokemonDetailMapper
    }

    func getPokemons(
        limit: Int,
        offset: Int
    ) async throws -> [Pokemon] {

        let response = try await remoteDataSource.fetchPokemons(
            limit: limit,
            offset: offset
        )

        return pokemonMapper.map(dtos: response.results)
    }
    
    func getPokemonDetail(id: Int) async throws -> PokemonDetail {
        
        let dto = try await remoteDataSource.fetchPokemonDetail(
            id: id
        )

        return pokemonDetailMapper.map(dto: dto)
    }
}
