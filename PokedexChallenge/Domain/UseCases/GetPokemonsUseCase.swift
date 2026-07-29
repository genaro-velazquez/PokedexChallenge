
//
//  GetPokemonsUseCase.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation


struct GetPokemonsUseCase{
    
    private let repository: PokemonRepository
    
    init(repository: PokemonRepository) {
        self.repository = repository
    }
    
    func execute(
        limit: Int,
        offset:Int
    ) async throws -> [Pokemon] {
        try await repository.getPokemons(
            limit: limit,
            offset: offset
        )
    }
    
}
