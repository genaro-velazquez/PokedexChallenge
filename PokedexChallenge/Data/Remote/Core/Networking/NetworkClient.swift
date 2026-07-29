//
//  NetworkClient.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import Foundation

protocol NetworkClient{
    func send<T: Decodable>(
        endpoint: Endpoint
    ) async throws -> T
}
