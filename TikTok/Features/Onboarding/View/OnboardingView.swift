//
//  OnboardingView.swift
//  TikTok
//
//  Created by Anirudh Singh on 01/01/26.
//

import SwiftUI

struct OnboardingView: View {
    @StateObject var vm: OnboardingViewModel
    
    var body: some View {
        VStack {
            Text("Onboarding View")
            
            Button("Done") {
                vm.markOnboardingComplete()
            }
        }
    }
}

#Preview {
    OnboardingView(vm: OnboardingViewModel())
}
