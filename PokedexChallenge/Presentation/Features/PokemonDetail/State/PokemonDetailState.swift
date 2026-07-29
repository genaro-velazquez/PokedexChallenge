//
//  PokemonDetailState.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

enum PokemonDetailState {

    case idle

    case loading

    case success(PokemonDetail)

    case error(Error)

}
