//
//  HomeCoorindator.swift
//  TikTok
//
//  Created by Anirudh Singh on 03/01/26.
//

import SwiftUI
import Combine

enum HomeFlow {
    case friends;
    case create;
    case inbox;
    case profile;
}

class HomeCoorindator: ObservableObject {
    @Published var path = NavigationPath()
    
    func goto(page: HomeFlow) {
        path.append(page)
    }
}
