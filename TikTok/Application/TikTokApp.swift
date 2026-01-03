//
//  TikTokApp.swift
//  TikTok
//
//  Created by Anirudh Singh on 01/01/26.
//

import SwiftUI

@main
struct TikTokApp: App {
    @StateObject private var coordinator = ApplicationCoorindator()
    let signupCoordinator = SignupCoorindator()
    let onboardingCoordinator = OnboardingCoordinator()
    let homeCoorindator = HomeCoorindator()

    var body: some Scene {
        WindowGroup {
            Group {
                switch coordinator.flow {
                case .splash:
                    SplashView()
                case .signup:
                    SignupViewCoordinator(coordinator: signupCoordinator) {
                        coordinator.moveToOnboarding()
                    }
                case .onboarding:
                    OnboardingViewCoordinator(
                        coordinator: onboardingCoordinator
                    ) {
                        coordinator.moveToHome()
                    }
                case .home:
                    HomeViewCoordinator(coordinator: homeCoorindator) {
                        coordinator.logout()
                    }
                }
            }
            .onAppear {
                Task {
                    await coordinator.start()
                }
            }
        }
    }
}
