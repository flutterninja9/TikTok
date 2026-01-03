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
            OnboardingView(vm: createOnboardingViewModel())
                .navigationDestination(for: OnboardingStep.self) { path in
                    switch path {
                    case .swipeUpToStart:
                        Text("Swipe up to start")
                    }
                }
        }
    }
    
    private func createOnboardingViewModel() -> OnboardingViewModel {
        let vm = OnboardingViewModel()
        vm.onSuccess = onSuccess
        
        return vm
    }
}
