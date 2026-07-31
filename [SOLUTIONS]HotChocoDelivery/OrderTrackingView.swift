//
//  OrderTrackingView.swift
//  HotChocoDelivery
//

import SwiftUI

struct OrderTrackingView: View {

    @EnvironmentObject var store: OrderStore

    @State var tick = 0

    var body: some View {
        VStack {
            Text("Your Orders")
                .font(.system(size: 28, weight: .bold))
                .frame(width: 300, height: 60)

            ScrollView {
                VStack {
                    ForEach(0..<store.orders.count, id: \.self) { i in
                        VStack(alignment: .leading) {
                            Text("Order #\(store.orders[i].id)")
                                .font(.system(size: 16, weight: .semibold))

                            Text(store.orders[i].drinkName)
                                .font(.system(size: 13))
                                .foregroundColor(.gray)

                            if store.orders[i].status == 1 {
                                Text("Preparing")
                                    .foregroundColor(.orange)
                            } else if store.orders[i].status == 2 {
                                Text("Out for delivery")
                                    .foregroundColor(.blue)
                            } else if store.orders[i].status == 3 {
                                Text("Delivered")
                                    .foregroundColor(.green)
                            } else if store.orders[i].status == 4 {
                                Text("Cancelled")
                                    .foregroundColor(.red)
                            } else {
                                Text("null")
                            }

                            Text(store.orders[i].Address)
                                .font(.system(size: 11))
                                .foregroundColor(.gray)
                                .frame(width: 300, height: 16, alignment: .leading)

                            Text(String(store.orders[i].placedAt.prefix(16)))
                                .font(.system(size: 11))
                                .foregroundColor(.gray)
                        }
                        .frame(width: 340, height: 130, alignment: .leading)
                        .background(Color.white)
                        .cornerRadius(14)
                        .padding(.bottom, 8)
                    }
                }
            }
            .frame(height: 500)

            Spacer()
        }
        .onAppear {
            Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
                tick = tick + 1
            }
        }
    }
}

#Preview {
    OrderTrackingView()
}
