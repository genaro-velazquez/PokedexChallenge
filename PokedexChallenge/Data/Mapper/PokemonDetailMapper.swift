//
//  PokemonDetailMapper.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

struct PokemonDetailMapper {

    func map(
        dto: PokemonDetailDTO
    ) -> PokemonDetail {

        PokemonDetail(
            id: dto.id,
            name: dto.name,
            imageURL: PokemonImageURLBuilder.makeImageURL(for: dto.id),
            height: dto.height,
            weight: dto.weight,
            types: dto.types.map { $0.type.name.capitalized }
        )

    }

}
