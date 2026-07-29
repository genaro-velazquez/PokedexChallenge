//
//  PokedexChallengeApp.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import SwiftUI
import SwiftData

@main
struct PokedexChallengeApp: App {
    
    private let appContainer = AppContainer()

    var body: some Scene {

        WindowGroup {
            RootView(appContainer: appContainer)
        }

    }

}

