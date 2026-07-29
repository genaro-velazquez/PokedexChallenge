//
//  PokemonImageURLBuilder.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

enum PokemonImageURLBuilder {

    static func makeImageURL(
        for id: Int
    ) -> URL? {

        URL(
            string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(id).png"
        )

    }
}
