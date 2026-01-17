//
//  ReservationForm.swift
//  LemonRestaurant
//
//  Created by Samantha Jimenez on 08/01/26.
//

import SwiftUI

struct ReservationForm: View {
    //constants
    let restaurantName = "Lemon Restaurant"
    let maxGuest = 10
    
    // state variables
    // "if the value change, the UI will be uptdated"
    @State private var userName = ""
    @State private var guestCount = 1
    @State private var phoneNumber = ""
    @State private var previewText = ""
    @State private var children = 0
    @State private var showMessage = false
    
    //1) label for guest
    func guestLabel(_ count:Int) -> String {
        count == 1 ? "Guest" : "Guests"
    }
    
    //2) label for children
    func childrenLabel(_ count:Int) -> String{
        count == 1 ? "Child" : "Children"
    }
    
    //3) estimation function
    // adults 15.00 x2
    // children 9.00 x2
    func estimateTotal(_ adults: Int,_ children: Int) -> Double{
        let adultPrice = 15.0
        let childPrice = 9.0
        
        return Double(adults) * adultPrice + Double(children) * childPrice
    }
    
    var body: some View {
        
        Form{
            //header
            Section{
                Text(restaurantName)
                    .font(.title3)
                    .bold()
                Text("Reservation form")
                    .foregroundColor(.secondary)
            }
            
            Section(header: Text("Reservation details")){
                TextField("Name",text: $userName)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled(true)
                
                if userName.isEmpty {
                    Text("Please enter a name")
                        .font(.footnote)
                        .foregroundColor(.red)
                }
                
                // use a constant
                Stepper("Guests: \(guestCount)", value: $guestCount, in: 1...maxGuest)
                
                if guestCount >= 8 {
                    Text("Large group — we’ll do our best to accommodate you.")
                        .font(.footnote)
                        .foregroundColor(.orange)
                }
                
                Stepper("Children: \(children)", value: $children, in: 0...10)
                
                // if we have children display the text: "Kid's menu available"
                
                if children > 0 {
                        Text("Kid's menu available!")
                            .font(.footnote)
                }
                
                TextField("Phone:", text: $phoneNumber)
                    .keyboardType(.numberPad)
                
                Toggle("Show special text",isOn: $showMessage)
                
                if showMessage {
                    Text("Welcome")
                }
                
                Button("Preview reservation"){
                    previewText = """
                        Name: \(userName)
                        Guest: \(guestCount)
                        Phone: \(phoneNumber)
                        Children: \(children)
                        """
                }.disabled(userName.isEmpty)
                
            }
            
            Section(header: Text("Preview")){
                Text(previewText)
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .textSelection(.enabled)
            }
            
            Section(header: Text("Summary")){
                VStack{
                    //header
                    HStack{
                        Text("Reservation details")
                            .font(.headline)
                        Spacer()
                        Image(systemName:"text.document")
                        
                    }
                    
                    HStack { Text("Name"); Spacer(); Text(userName)}
                    HStack { Text(guestLabel(guestCount)); Spacer(); Text("\(guestCount)")}
                    HStack { Text(childrenLabel(children)); Spacer(); Text("\(children)")}
                    //amount of guest
                    //amount of children
                    
                    HStack{
                        Text("Estimated total")
                        Spacer()
                        Text("$\(estimateTotal(guestCount,children),specifier: "%.2f")")
                    }
                }// end of VStack
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
            }// end of summary section
            
            
        }
        
    }
}

#Preview {
    ReservationForm()
}
