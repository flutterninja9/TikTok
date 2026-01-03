//
//  OboardingCoordinator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI
import Combine

enum OnboardingStep {
    case swipeUpToStart;
}

class OnboardingCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    
    func next(step: OnboardingStep) {
        path.append(step)
    }
}
