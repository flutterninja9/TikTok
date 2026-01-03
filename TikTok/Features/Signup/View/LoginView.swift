//
//  LoginView.swift
//  TikTok
//
//  Created by Anirudh Singh on 01/01/26.
//

import SwiftUI

struct LoginView: View {
    @StateObject var vm: SignupViewModel
    
    var body: some View {
        VStack(alignment: .center) {
            Text("Login")
                .font(.largeTitle)
                .bold()
            
            Button("Login") {
                Task {
                    await vm.login()
                }
            }
        }
    }
}


#Preview {
    LoginView(vm: SignupViewModel())
}
