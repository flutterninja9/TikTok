//
//  HomeView.swift
//  TikTok
//
//  Created by Anirudh Singh on 01/01/26.
//

import SwiftUI

struct HomeView: View {
    @StateObject var vm: HomeViewModel
    
    var body: some View {
        VStack {
            Text("Home")
            
            Button("Logout") {
                vm.logout()
            }
        }
    }
}

#Preview {
    HomeView(vm: HomeViewModel())
}
