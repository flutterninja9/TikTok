//
//  LoginViewModel.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import Foundation
import Combine

class SignupViewModel: ObservableObject {
    var onSuccess: (() -> Void)?
    
    func login() async -> Void {
        try? await Task.sleep(for: .seconds(2))
        onSuccess?()
    }
}
