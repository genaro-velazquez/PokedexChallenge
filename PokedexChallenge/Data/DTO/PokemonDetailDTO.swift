//
//  PokemonDetailDTO.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

struct PokemonDetailDTO: Decodable {

    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let types: [PokemonTypeDTO]

}
