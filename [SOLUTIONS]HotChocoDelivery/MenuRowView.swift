//
//  MenuRowView.swift
//  HotChocoDelivery
//

import SwiftUI

struct MenuRowView: View {

    var item: Drink
    var symbol: String

    var body: some View {
        HStack {
            Image(systemName: item.imageName)
                .font(.system(size: 30))
                .foregroundColor(Color(red: 0.35, green: 0.18, blue: 0.09))
                .frame(width: 60, height: 60)
                .offset(x: 10, y: 0)

            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.system(size: 17, weight: .semibold))
                    .frame(width: 190, height: 22, alignment: .leading)

                Text(item.description)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                    .frame(width: 190, height: 30, alignment: .leading)

                HStack(spacing: 4) {
                    Text(sizes[item.size])
                        .font(.system(size: 11))
                        .padding(4)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(4)

                    if item.temperature == 3 {
                        Text("EXTRA HOT")
                            .font(.system(size: 11))
                            .padding(4)
                            .background(Color.red.opacity(0.2))
                            .cornerRadius(4)
                    } else if item.temperature == 2 {
                        Text("HOT")
                            .font(.system(size: 11))
                            .padding(4)
                            .background(Color.orange.opacity(0.2))
                            .cornerRadius(4)
                    } else {
                        Text("WARM")
                            .font(.system(size: 11))
                            .padding(4)
                            .background(Color.yellow.opacity(0.2))
                            .cornerRadius(4)
                    }
                }
                .offset(x: 0, y: 2)
            }
            .offset(x: 16, y: 0)

            Spacer()

            VStack {
                Text("\(symbol)\(String(format: "%.2f", item.price))")
                    .font(.system(size: 16, weight: .bold))
                    .frame(width: 70, height: 20)

                if item.isAvailable == false {
                    Text("Sold out")
                        .font(.system(size: 10))
                        .foregroundColor(.red)
                        .frame(width: 70, height: 14)
                }
            }
            .offset(x: -14, y: 0)
        }
        .frame(width: 360, height: 96)
        .background(Color.white)
        .cornerRadius(16)
    }
}

#Preview {
    MenuRowView(item: makeSampleMenu()[0], symbol: "S$")
}
