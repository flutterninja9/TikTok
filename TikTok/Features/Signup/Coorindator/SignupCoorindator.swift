//
//  AuthCoorindator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI
import Combine

enum SignupFlow {
    case signUpIntro;
    case signUpBirthdayEntry;
    case phoneOrEmail;
    case phoneOtp;
    case createPassword;
    case createNickname;
    
}

class SignupCoorindator: ObservableObject {
    @Published var path = NavigationPath()
    
    @ViewBuilder
    func start(onSuccess: @escaping () -> Void) -> some View {
        LoginView(vm: self.createVm(onSuccess: onSuccess))
            .navigationDestination(for: SignupFlow.self) { path in
                switch path {
                case .signUpIntro:
                    LoginView(vm: self.createVm(onSuccess: onSuccess))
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
    
    private func createVm(onSuccess: @escaping () -> Void) -> SignupViewModel {
        let vm = SignupViewModel()
        vm.onSuccess = onSuccess
        
        return vm
    }
}
