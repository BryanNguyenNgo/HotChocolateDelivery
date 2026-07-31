//
//  _SOLUTIONS_HotChocoDeliveryApp.swift
//  [SOLUTIONS]HotChocoDelivery
//
//  Created by Bryan Nguyen on 31/7/26.
//

import SwiftUI

@main
struct _SOLUTIONS_HotChocoDeliveryApp: App {
    @ObservedObject var store = OrderStore()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
