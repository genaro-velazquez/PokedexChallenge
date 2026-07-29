//
//  PokemonEndpoint.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import Foundation

enum PokemonEndpoint {
    case list(limit: Int, offset: Int)
    case detail(id: Int)
}

extension PokemonEndpoint: Endpoint {

    var path: String {
        switch self {

        case .list:
            return "pokemon"

        case .detail(let id):
            return "pokemon/\(id)"
        }
    }

    var method: HTTPMethod {
        .get
    }

    var queryItems: [URLQueryItem]? {

        switch self {

        case let .list(limit, offset):

            return [
                URLQueryItem(name: "limit", value: "\(limit)"),
                URLQueryItem(name: "offset", value: "\(offset)")
            ]

        case .detail:
            return nil
        }
    }
    
    var headers: [String : String]? {
        nil
    }
    
    var body: Data? {
        nil
    }
}
