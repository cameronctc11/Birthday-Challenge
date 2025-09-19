//
//  ContentView.swift
//  Birthday Challenge
//
//  Created by McKenzie, Cameron - Student on 9/19/25.
//

import SwiftUI
struct ContentView: View {
    @State private var name = ""
    @State private var birthday = Date()
    @State private var selectedColor: Color = .blue
    @State private var fontSize: Double = 18
    @State private var showMessage: Bool = false
    
    var body: some View {
            VStack(spacing:25){
                Image(.bdaycake)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 100)
                Text("Birthday Tracker")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                
            }
        VStack(spacing: 15) {
            TextField("Enter name", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
            Text("Name entered: \(name)")
            
            DatePicker("Select Birthday", selection: $birthday, displayedComponents: .date)
                .datePickerStyle(.compact)
                .padding(.horizontal)
            
            ColorPicker("Pick a color", selection: $selectedColor)
                .padding(.horizontal)
            
        }
        VStack {
            Text("Font Size: \(Int(fontSize))")
            Slider(value: $fontSize, in: 12...36, step: 1)
                .padding(.horizontal)
        }
        Button(action: { showMessage.toggle() }) {
            Text("Show Birthday Message")
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.pink)
                .foregroundColor(.white)
                .cornerRadius(12)
                .shadow(radius: 4)
        }
        .padding(.horizontal)
        
        if !name.isEmpty {
            VStack(spacing: 10) {
                Text(name)
                    .font(.system(size: fontSize, weight: .bold))
                    .foregroundColor(selectedColor)
                
                Text(birthday.formatted(date: .long, time: .omitted))
                    .font(.system(size: fontSize))
                    .foregroundColor(selectedColor)
                
                if showMessage {
                    Text(" Happy Birthday, \(name)! ")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.orange)
                        .transition(.opacity)
                    
                    Image(.confetti)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                }
            }
            .padding()
            .cornerRadius(12)
            .shadow(radius: 3)
        }
        Spacer()
    }
}

    #Preview {
        ContentView()
    }

