//
//  PokemonInfoRow.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//

import SwiftUI

struct PokemonInfoRow: View {

    let title: String
    let value: String

    var body: some View {

        HStack {

            Text(title)
                .font(.headline)

            Spacer()

            Text(value)
                .foregroundStyle(.secondary)

        }
        .padding(.vertical, 4)

    }

}
