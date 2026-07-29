//
//  Pokemon.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import Foundation

struct Pokemon: Identifiable, Equatable{
    let id: Int
    let name: String
    let imageURL: URL?
}
