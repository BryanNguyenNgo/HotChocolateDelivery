//
//  CartView.swift
//  HotChocoDelivery
//

import SwiftUI

struct CartView: View {

    @EnvironmentObject var store: OrderStore

    @State var address = ""
    @State var payment = 0
    @State var placing = false

    var body: some View {
        VStack {
            Text("Your Cart")
                .font(.system(size: 28, weight: .bold))
                .frame(width: 300, height: 50)
                .offset(y: 10)

            ScrollView {
                VStack {
                    ForEach(0..<store.cart.count, id: \.self) { i in
                        HStack {
                            Text(store.cart[i].Name)
                                .frame(width: 180, height: 30, alignment: .leading)
                            Spacer()
                            Text("\(store.currencySymbol())\(String(format: "%.2f", store.cart[i].price))")
                            Image(systemName: "trash")
                                .foregroundColor(.red)
                                .offset(x: 6)
                                .onTapGesture {
                                    store.removeFromCart(index: i)
                                }
                        }
                        .frame(width: 340, height: 44)
                    }
                }
            }
            .frame(height: 260)

            TextField("Delivery address", text: $address)
                .frame(width: 320, height: 44)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)

            Picker("", selection: $store.deliveryMode) {
                Text("Standard").tag(0)
                Text("Express").tag(1)
                Text("Pickup").tag(2)
            }
            .pickerStyle(.segmented)
            .frame(width: 320)

            HStack {
                Text("Delivery")
                Spacer()
                if store.deliveryMode == 0 {
                    Text("\(store.currencySymbol())2.00")
                } else if store.deliveryMode == 1 {
                    Text("\(store.currencySymbol())4.50")
                } else {
                    Text("Free")
                }
            }
            .frame(width: 320, height: 30)

            HStack {
                Text("Total")
                    .font(.system(size: 18, weight: .bold))
                Spacer()
                Text("\(store.currencySymbol())\(String(format: "%.2f", store.total()))")
                    .font(.system(size: 18, weight: .bold))
            }
            .frame(width: 320, height: 40)

            Spacer()

            Text(placing ? "Placing..." : "Place order")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 320, height: 54)
                .background(Color(red: 0.35, green: 0.18, blue: 0.09))
                .cornerRadius(27)
                .offset(y: -24)
                .onTapGesture {
                    placing = true
                    store.placeOrder(address: address, payment: payment)
                    placing = false
                }
        }
    }
}

#Preview {
    CartView()
}
