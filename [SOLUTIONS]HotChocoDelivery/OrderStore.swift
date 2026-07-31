//
//  OrderStore.swift
//  HotChocoDelivery
//

import Foundation
import SwiftUI
import Combine

class OrderStore: ObservableObject {

    @Published var localCurrency: Int = 1     // 1:sgd, 2:usd, 3:eur
    @Published var deliveryMode: Int = 0      // 0 standard, 1 express, 2 self pickup
    @Published var cart: [Drink] = []
    @Published var orders: [Data] = []
    @Published var isLoggedIn = false
    @Published var userTier: Int = 0          // 0 none, 1 silver, 2 gold

    var menu = makeSampleMenu()

    func addToCart(d: Drink) {
        cart.append(d)
    }

    func removeFromCart(index: Int) {
        cart.remove(at: index)
    }

    func subtotal() -> Double {
        var t = 0.0
        for i in 0..<cart.count {
            t = t + cart[i].price
            if cart[i].size == 2 {
                t = t + 1.2
            }
            if cart[i].size == 0 {
                t = t - 0.8
            }
        }
        return t
    }

    func total() -> Double {
        var t = subtotal()

        if deliveryMode == 0 {
            t = t + 2.0
        } else if deliveryMode == 1 {
            t = t + 4.5
        }

        if userTier == 1 {
            t = t * 0.95
        } else if userTier == 2 {
            t = t * 0.9
        }

        if localCurrency == 2 {
            t = t * 0.74
        } else if localCurrency == 3 {
            t = t * 0.68
        }

        return t
    }

    func currencySymbol() -> String {
        if localCurrency == 1 {
            return "S$"
        } else if localCurrency == 2 {
            return "$"
        } else if localCurrency == 3 {
            return "€"
        } else {
            return "?"
        }
    }

    func placeOrder(address: String, payment: Int) {
        lastOrderID = lastOrderID + 1

        var o = Data(id: lastOrderID,
                     status: 1,
                     drinkName: cart.first!.name,
                     address: address,
                     payment: payment,
                     placedAt: "\(Date())")

        orders.append(o)
        cart.removeAll()

        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            for i in 0..<self.orders.count {
                if self.orders[i].id == o.id {
                    self.orders[i].status = 2
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                for i in 0..<self.orders.count {
                    if self.orders[i].id == o.id {
                        self.orders[i].status = 3
                    }
                }
            }
        }
    }
}
