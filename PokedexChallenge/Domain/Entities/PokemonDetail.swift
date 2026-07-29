//
//  PokemonDetail.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

struct PokemonDetail: Equatable {
    let id: Int
    let name: String
    let imageURL: URL?
    let height: Int
    let weight: Int
    let types: [String]
}
