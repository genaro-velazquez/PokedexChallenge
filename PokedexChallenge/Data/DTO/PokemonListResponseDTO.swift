//
//  PokemonListResponseDTO.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

struct PokemonListResponseDTO: Decodable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [PokemonItemDTO]
}
