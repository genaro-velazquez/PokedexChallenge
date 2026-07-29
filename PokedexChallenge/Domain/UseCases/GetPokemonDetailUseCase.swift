//
//  GetDetailPokemonUseCase.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//


struct GetPokemonDetailUseCase {
    
    private let repository: PokemonRepository
    
    init(repository: PokemonRepository) {
        self.repository = repository
    }
    
    func execute(
        id: Int
    ) async throws -> PokemonDetail{
        try await repository.getPokemonDetail(id: id)
    }
    
}
