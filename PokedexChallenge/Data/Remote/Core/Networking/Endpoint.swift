//
//  Endpoint.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import Foundation

protocol Endpoint{
    var path: String { get }
    var method: HTTPMethod { get }
    var queryItems: [URLQueryItem]? { get }
    var headers: [String: String]? { get }
    var body: Data? { get }
}
