//
//  ContentView.swift
//  ConversionApp
//
//  Created by Alikhan Zhanibek on 2025-10-22.
//

import SwiftUI
struct ContentView: View {
    
    // combination of constant variables with @State variables
    
    @State private var userInput = 0.0
    
    let outputUnit = ["meters", "kilometers", "feet", "yards", "miles"]
    
    @State private var outputUnitText = "meters"
    @State private var inputUnitText = "meters"
    @FocusState private var isFocused: Bool
    

    let feetPerMeter  = 3.280839895013123
    let yardsPerMeter = 1.0936132983377078
    let metersPerMile = 1609.344

    
    // calculation logic
    
    var inputValue: Double {
        
        let finalInput: Double = userInput

        switch inputUnitText {
        case "meters":
            return finalInput
        case "kilometers":
            return finalInput * 1000
        case "feet":
            return finalInput / feetPerMeter
        case "yards":
            return finalInput / yardsPerMeter
        case "miles":
            return finalInput * metersPerMile
        default:
            return finalInput
        }

        
    }
    

    var outputValue: Double {
        
        let finalOutput: Double = inputValue

        switch outputUnitText {
        case "meters":
            return finalOutput
        case "kilometers":
            return finalOutput / 1000
        case "feet":
            return finalOutput * feetPerMeter
        case "yards":
            return finalOutput * yardsPerMeter
        case "miles":
            return finalOutput / metersPerMile
        default:
            return finalOutput
        }

    }
    
    
    // UI Design
    
    var body: some View {
        NavigationStack {
            ZStack {
                RadialGradient(
                        gradient: Gradient(colors: [Color.purple, Color.indigo, Color.black]),
                        center: .center,
                        startRadius: 50,
                        endRadius: 500
                    )
                    .ignoresSafeArea()
                VStack {
                    Form {
                        Section {
                            TextField("Input", value:$userInput, format: .number)
                                .focused($isFocused)
                                .keyboardType(.numberPad)
                            
                            Picker("Input conversion unit", selection: $inputUnitText) {
                                ForEach(outputUnit, id: \.self) {
                                    Text($0)
                                }
                            }
                        } header: {
                            Text ("Select output")
                                .foregroundStyle(.white)
                                .fontWeight(.semibold)
                        }
                        
                        Section {
                            Text(outputValue, format: .number)
                            
                            Picker("Output conversion unit", selection: $outputUnitText) {
                                ForEach(outputUnit, id: \.self) {
                                    Text($0)
                                }
                            }
                        } header : {
                            Text("Conversion result")
                                .foregroundStyle(.white)
                                .fontWeight(.semibold)
                        }
                    }
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
                }
            }
            
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("WeConvert")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)
                        .padding(.top, 100)
                }
            }

            // keyboard closing button
            
            .toolbar {
                ToolbarItemGroup(placement: .keyboard){
                    Spacer()
                    Button("Done"){
                        isFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
