//
//  ContentView.swift
//  BirthDayChallenge
//
//  Created by Dittrich, Jan - Student on 9/19/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var BDayName = ""
    @State private var BDayDate: Date = Date()
    @State private var TextColor: Color = .black
    @State private var DarkModeSwitch = false
    @State private var StepperValue: Int = 20
    
    var body: some View {
        ZStack{
            Rectangle()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea(edges: .all)
                .foregroundStyle(DarkModeSwitch ? Color.black : Color.white)
            VStack {
                Text("Please enter the date and the name of the person you want to wish a birthday to.")
                    .font(.system(size: 20))
                    .foregroundStyle(DarkModeSwitch ? Color.white : Color.black)
                Spacer()
                DatePicker("Which date?", selection: $BDayDate)
                    .foregroundStyle(DarkModeSwitch ? Color.white : Color.black)
                Spacer()
                TextField("Name?", text: $BDayName)
                    .textFieldStyle(.roundedBorder)
                    .foregroundStyle(DarkModeSwitch ? Color.white : Color.black)
                Spacer()
                HStack{
                    Image(systemName: "birthday.cake.fill")
                        .foregroundStyle(TextColor)
                        .font(.system(size: 40))
                    Text("\(BDayName) has on the \(BDayDate, style: .date) Birthday!")
                        .foregroundStyle(TextColor)
                        .font(.system(size: CGFloat(StepperValue)))
                }
                Spacer()
                ColorPicker("Which Color should the Text have?", selection: $TextColor)
                    .foregroundStyle(DarkModeSwitch ? Color.white : Color.black)
                Spacer()
                Stepper("\(StepperValue)", value: $StepperValue, in: 20...200)
                    .foregroundStyle(DarkModeSwitch ? Color.white : Color.black)
                Spacer()
                Toggle("Light/Dark Mode", isOn: $DarkModeSwitch)
                    .foregroundStyle(DarkModeSwitch ? Color.white : Color.black)
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
