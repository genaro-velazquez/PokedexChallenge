//
//  PokemonListState.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

enum PokemonListState {

    case idle

    case loading

    case success([Pokemon])

    case empty

    case error(Error)

}
