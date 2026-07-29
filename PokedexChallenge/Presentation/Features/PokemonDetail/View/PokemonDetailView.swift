//
//  PokemonDetailView.swift
//  PokedexChallenge
//
//  Created by Henry on 29/07/26.
//


import SwiftUI

struct PokemonDetailView: View {

    @Bindable
    var viewModel: PokemonDetailViewModel

    var body: some View {

        content
            .navigationTitle("Pokémon")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await viewModel.loadPokemon()
            }

    }

}

private extension PokemonDetailView {

    @ViewBuilder
    var content: some View {

        switch viewModel.state {

        case .idle:
            Color.clear

        case .loading:
            ProgressView()

        case .success(let pokemon):
            successView(pokemon)

        case .error(let error):
            Text(error.localizedDescription)

        }

    }

    func successView(
        _ pokemon: PokemonDetail
    ) -> some View {

        ScrollView {

            VStack(spacing: 24) {

                AsyncImage(url: pokemon.imageURL) { phase in

                    switch phase {

                    case .empty:
                        ProgressView()
                            .frame(width: 180, height: 180)

                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(width: 180, height: 180)

                    case .failure:
                        Image(systemName: "photo")
                            .font(.system(size: 80))
                            .frame(width: 180, height: 180)

                    @unknown default:
                        EmptyView()

                    }

                }

                VStack(spacing: 8) {

                    Text(pokemon.name.capitalized)
                        .font(.largeTitle)
                        .bold()

                    Text(String(format: "#%03d", pokemon.id))
                        .foregroundStyle(.secondary)

                }

                HStack {

                    ForEach(pokemon.types, id: \.self) { type in

                        Text(type)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color.gray.opacity(0.2))
                            .clipShape(Capsule())

                    }

                }

                VStack(spacing: 16) {

                    PokemonInfoRow(
                        title: "Height",
                        value: "\(pokemon.height)"
                    )

                    Divider()

                    PokemonInfoRow(
                        title: "Weight",
                        value: "\(pokemon.weight)"
                    )

                }
                .padding()

            }
            .padding()

        }

    }

}
