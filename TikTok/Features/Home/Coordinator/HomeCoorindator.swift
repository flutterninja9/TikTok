//
//  HomeCoorindator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI
import Combine

enum HomeFlow {
    case feed;
    case friends;
    case create;
    case inbox;
    case profile;
}

class HomeCoorindator: ObservableObject {
    @Published var path = NavigationPath()
    
    @ViewBuilder
    func start(onLogout: @escaping () -> Void) -> some View {
        HomeView(vm: self.getVm(onLogout: onLogout))
            .navigationDestination(for: HomeFlow.self) { path in
                switch path {
                case .feed:
                    HomeView(vm: self.getVm(onLogout: onLogout))
                case .friends:
                    Text("Friends")
                case .create:
                    Text("Create")
                case .inbox:
                    Text("Inbox")
                case .profile:
                    Text("Profile")
                }
            }
    }
    
    private func getVm(onLogout: @escaping () -> Void) -> HomeViewModel {
        let vm = HomeViewModel()
        vm.onLogout = onLogout
        
        return vm
    }
}
