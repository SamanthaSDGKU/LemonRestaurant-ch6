//
//  ContentView.swift
//  LemonRestaurant
//
//  Created by Samantha Jimenez on 06/01/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "iphone")
                .font(.system(size:50))
                .foregroundStyle(.green)
            Text("Welcome to iOS 101!")
                .font(.title2)
                .padding()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
