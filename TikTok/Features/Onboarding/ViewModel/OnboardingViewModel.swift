//
//  OnboardingViewModel.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI
import Combine

class OnboardingViewModel: ObservableObject {
    var onSuccess: (() -> Void)?
    
    func markOnboardingComplete() {
        onSuccess?()
    }
}
