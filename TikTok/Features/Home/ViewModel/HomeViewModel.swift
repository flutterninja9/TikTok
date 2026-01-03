//
//  HomeViewModel.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import Foundation
import Combine

class HomeViewModel: ObservableObject {
    var onLogout: (() -> Void)?
    
    func logout() {
        onLogout?()
    }
}
