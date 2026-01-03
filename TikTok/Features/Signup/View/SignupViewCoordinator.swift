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
            LoginView(vm: createVm())
                .navigationDestination(for: SignupFlow.self) { path in
                    switch path {
                    case .signUpBirthdayEntry:
                        Text("Step 2")
                    case .phoneOrEmail:
                        Text("Step 3")
                    case .phoneOtp:
                        Text("Step 4")
                    case .createPassword:
                        Text("Step 5")
                    case .createNickname:
                        Text("Step 6")
                    }
                }
        }
    }
    
    private func createVm() -> SignupViewModel {
        let vm = SignupViewModel()
        vm.onSuccess = onSuccess
        
        return vm
    }
}
