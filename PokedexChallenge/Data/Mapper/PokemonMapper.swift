//
//  PokemonMapper.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import Foundation

struct PokemonMapper {

    func map(
        dtos: [PokemonItemDTO]
    ) -> [Pokemon] {

        dtos.map { map(dto: $0) }

    }
    
    func map(
        dto: PokemonItemDTO
    ) -> Pokemon {
        
        let id = extractID(from: dto.url)

        return Pokemon(
            id: id,
            name: dto.name,
            imageURL: PokemonImageURLBuilder.makeImageURL(for: id)
        )
    }

    private func extractID(from url: String) -> Int {

        guard
            let idString = url
                .split(separator: "/")
                .last(where: { !$0.isEmpty }),
            let id = Int(idString)
        else {
            assertionFailure("Invalid Pokemon URL: \(url)")
            return 0
        }

        return id
    }

}
