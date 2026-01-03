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

    var body: some Scene {
        WindowGroup {
            Group {
                switch coordinator.flow {
                case .splash:
                    SplashView()
                case .signup:
                    SignupViewCoordinator {
                        coordinator.moveToOnboarding()
                    }
                case .onboarding:
                    OnboardingViewCoordinator {
                        coordinator.moveToHome()
                    }
                case .home:
                    HomeViewCoordinator {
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
