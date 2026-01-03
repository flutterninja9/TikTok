//
//  ApplicationCoorindator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import Foundation
import Combine

enum AppFlow {
    case splash;
    case signup;
    case onboarding;
    case home;
}

class ApplicationCoorindator: ObservableObject {
    @Published var flow: AppFlow = .splash
    
    func start() async -> Void {
        try? await Task.sleep(for: .seconds(2))
        // decide which flow to take the user to
        flow = .signup
    }
    
    func logout() {
        flow = .signup
    }
    
    func createSignupViewModel() -> SignupViewModel {
        var vm = SignupViewModel()
        vm.onSuccess = {
            self.flow = .onboarding
        }
        
        return vm
    }
    
    func createOnboardingViewModel() -> OnboardingViewModel {
        var vm = OnboardingViewModel()
        vm.onSuccess = {
            self.flow = .home
        }
        
        return vm
    }
    
    func createHomeViewModel() -> HomeViewModel {
        var vm = HomeViewModel()
        vm.onLogout = {
            self.flow = .signup
        }
        
        return vm
    }
}
