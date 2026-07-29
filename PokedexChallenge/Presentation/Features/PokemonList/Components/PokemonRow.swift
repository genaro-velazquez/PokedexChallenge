//
//  PokemonRow.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import SwiftUI

struct PokemonRow: View {
    
    let pokemon: Pokemon
    
    var body: some View {

        HStack(spacing: 16) {

            AsyncImage(url: pokemon.imageURL) { phase in

                switch phase {

                case .empty:
                    placeholder

                case .success(let image):
                    imageView(image)

                case .failure:
                    placeholder

                @unknown default:
                    placeholder

                }

            }
            .frame(width: 56, height: 56)
            .background(Color.gray.opacity(0.08))
            .clipShape(Circle())


            VStack(alignment: .leading, spacing: 4) {

                Text(pokemon.name.capitalized)
                    .font(.headline)

                Text(String(format: "#%03d", pokemon.id))
                    .font(.caption)
                    .foregroundStyle(.secondary)

            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.tertiary)

        }
        .padding(.vertical, 8)


    }
        
}



private extension PokemonRow {

    var placeholder: some View {

        Circle()
            .fill(.gray.opacity(0.2))

    }

    func imageView(
        _ image: Image
    ) -> some View {

        image
            .resizable()
            .scaledToFit()
            .clipShape(Circle())

    }

}


