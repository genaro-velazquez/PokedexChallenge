//
//  PokemonTypeDTO.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

struct PokemonTypeDTO: Decodable {

    let slot: Int
    let type: PokemonTypeNameDTO

}
