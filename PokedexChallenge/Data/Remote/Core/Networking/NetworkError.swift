//
//  NetworkError.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import Foundation

enum NetworkError: Error{
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingError
    case unknown(Error)
}
