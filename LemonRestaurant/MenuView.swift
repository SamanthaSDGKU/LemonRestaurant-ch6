//
//  MenuView.swift
//  LemonRestaurant
//
//  Created by Samantha Jimenez on 15/01/26.
//

import SwiftUI

struct MenuView: View {
    // vars and const
    @State private var showMessage = false
    @State private var showAffordableOnly = false
    @State private var showDesserts = false
    // dictionary
    let menuItems: [String: Double] = [
        "Pizza":9.99,
        "Salad":8.50,
        "Steak": 15.00,
        "Beef burger": 12.00,
        "Lasagna":11.59,
        "Ramen":12.00,
        "Tacos":7.50
    ]
    
    // computed properties
    // do not store a value
    // each access recompute the value
    
    // Syntax
    /*
     var propertyName: Type {
        return a calculated value
     }
    */
     
    // Computed property 1 : sorted
    var sortedMenu: [(name: String, price: Double)]{
        menuItems
            .sorted { $0.key < $1.key }
            //array of (key, value)
            .map{ (name: $0.key, price: $0.value) }
            //rename tuple elements
    }
    
    //computed property 2: display affordables
    var displayedMenu: [(name: String, price: Double)]{
        if showAffordableOnly {
            return sortedMenu.filter { $0.price < 10 }
        }else{
            return sortedMenu
        }
        
    }
    
    // computed property 3: average
    var avergePrice: Double {
        let prices = displayedMenu.map { $0.price } // extract the values
        let total = prices.reduce(0, +) // sum
        return total / Double(prices.count)
    }
    
    
    func getTotalItems() -> Int {
        displayedMenu.count
    }
    
    func getHighestPrice() -> Double {
        var highest = 0.0
        for item in displayedMenu {
            if item.price > highest{
                highest = item.price
            }
        }
        return highest
    }
    
    func getLowestPrice() -> Double{
        var lowest = Double.greatestFiniteMagnitude
        for item in sortedMenu {
            if item.price < lowest{
                lowest = item.price
            }
        }
        
        return lowest
    }
    
    var body: some View {
        // 1. convert dictionary into a sorted array
        //let sortedMenu = menuItems.sorted { $0.key < $1.key }
        
        VStack{
            //header
            VStack{
                Image("littleLemonLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(height:50)
                Text("Today's menu")
                    .font(.title2)
                    .bold()
            }
            
            VStack{
                Toggle("Show welcome message", isOn: $showMessage)
                Toggle("Show only affordable items (< $10)", isOn: $showAffordableOnly)
            }
            .padding()
            
            //challenge display "Welcome to lemon restuarant"
            if showMessage {
                Text("Welcome to the lemon restaurant")
                    .font(.headline)
                    .foregroundColor(.green)
                    .padding(.horizontal)
            }
            
            Button("View Desserts"){
                showDesserts = true
            }
            .foregroundColor(.black)
            .sheet(isPresented:$showDesserts){
                
            }
            .padding()
            .background(Color.green.opacity(0.2))
            
            
            //list
            List{
                ForEach(displayedMenu, id: \.name){ name, price in
                    HStack{// Row
                        Text(name)
                            .font(.headline)
                        Spacer()
                        Text("$\(price, specifier:"%.2f")")
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical,5)
                }
            }
            
            //footer
            
            Section{
                VStack{
                    HStack{
                        Text("Total items: \(getTotalItems())")
                        Text("Average: $\(avergePrice,specifier:"%.2f")")
                            
                    }
                    
                    HStack{
                        Text("Lowest: $\(getLowestPrice(),specifier:"%.2f")")
                        Text("Highest: $\(getHighestPrice(),specifier:"%.2f")")
                    }
                    
                }
                .font(.caption)
            }
        }
    }
}

#Preview {
    MenuView()
}
