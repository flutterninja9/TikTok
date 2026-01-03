//
//  HomeViewCoordinator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI

struct HomeViewCoordinator: View {
    @StateObject private var coordinator = HomeCoorindator()
    var onLogout: () -> Void
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.start(onLogout: onLogout)
        }
    }
}
