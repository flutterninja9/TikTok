//
//  AuthCoorindator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI
import Combine

enum SignupFlow {
    case signUpBirthdayEntry;
    case phoneOrEmail;
    case phoneOtp;
    case createPassword;
    case createNickname;
    
}

class SignupCoorindator: ObservableObject {
    @Published var path = NavigationPath()
    
    
    func next(step: SignupFlow) {
        path.append(step)
    }
}
