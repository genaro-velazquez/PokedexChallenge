//
//  PokemonRepository.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import Foundation


protocol PokemonRepository{
    
    func getPokemons(
        limit: Int,
        offset: Int
    ) async throws -> [Pokemon]
    
    
    func getPokemonDetail(
        id: Int
    ) async throws -> PokemonDetail

    
}
