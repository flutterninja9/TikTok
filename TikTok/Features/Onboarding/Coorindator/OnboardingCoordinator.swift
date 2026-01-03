//
//  OboardingCoordinator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI
import Combine

enum OnboardingStep {
    case chooseIntrests;
    case swipeUpToStart;
}

class OnboardingCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    
    @ViewBuilder
    func start(onSuccess: @escaping () -> Void) -> some View {
        OnboardingView(vm: self.createOnboardingViewModel(onSuccess: onSuccess))
            .navigationDestination(for: OnboardingStep.self) { path in
                switch path {
                case .chooseIntrests:
                    OnboardingView(vm: self.createOnboardingViewModel(onSuccess: onSuccess))
                case .swipeUpToStart:
                    Text("Swipe up to start")
                }
            }
    }
    
    private func createOnboardingViewModel(onSuccess: @escaping () -> Void) -> OnboardingViewModel {
        let vm = OnboardingViewModel()
        vm.onSuccess = onSuccess
        
        return vm
    }
}
