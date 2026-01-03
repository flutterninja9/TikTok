//
//  HomeViewCoordinator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI

struct HomeViewCoordinator: View {
    @StateObject private var coordinator = HomeCoorindator()
    var onLogout: () -> Void
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            HomeView(vm: getVm())
                .navigationDestination(for: HomeFlow.self) { path in
                    switch path {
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
    }
    
    private func getVm() -> HomeViewModel {
        let vm = HomeViewModel()
        vm.onLogout = onLogout
        
        return vm
    }
}
