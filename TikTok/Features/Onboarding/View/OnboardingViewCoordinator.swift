//
//  OnboardingViewCoordinator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI

struct OnboardingViewCoordinator: View {
    @StateObject private var coordinator = OnboardingCoordinator()
    var onSuccess: () -> Void
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.start(onSuccess: onSuccess)
        }
    }
}
