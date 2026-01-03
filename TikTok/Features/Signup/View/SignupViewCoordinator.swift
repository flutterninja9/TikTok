//
//  SignupViewCoordinator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI
import Combine

struct SignupViewCoordinator: View {
    @StateObject private var coordinator = SignupCoorindator()
    let onSuccess: () -> Void
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.start(onSuccess: onSuccess)
        }
    }
}
