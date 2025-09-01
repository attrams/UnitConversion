//
//  ContentView.swift
//  UnitConversion
//
//  Created by Attrams on 31/08/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var temperature = 0.0
    @State private var inputUnit = "Celsius"
    @State private var outputUnit = "Celsius"
    @FocusState private var isTemperatureFocus: Bool

    let conversionUnit = ["Celsius", "Fahrenheit", "Kelvin"]
    var convertTemperature: Double {
        if inputUnit == "Celsius" && outputUnit == "Fahrenheit" {
            return (temperature * 9 / 5) + 32
        } else if inputUnit == "Fahrenheit" && outputUnit == "Celsius" {
            return (temperature - 32) * 5 / 9
        } else if inputUnit == "Celsius" && outputUnit == "Kelvin" {
            return temperature + 273.15
        } else if inputUnit == "Kelvin" && outputUnit == "Celsius" {
            return temperature - 273.15
        } else if inputUnit == "Fahrenheit" && outputUnit == "Kelvin" {
            return ((temperature - 32) * 5 / 9) + 273.15
        } else if inputUnit == "Kelvin" && outputUnit == "Fahrenheit" {
            return (temperature - 273.15) * 9 / 5 + 32
        } else {
            return temperature
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Input Temperature") {
                    TextField(
                        "Temperature",
                        value: $temperature,
                        format: .number
                    )
                    .keyboardType(.decimalPad)
                    .focused($isTemperatureFocus)
                }

                Section("Input Unit") {
                    Picker("Unit", selection: $inputUnit) {
                        ForEach(conversionUnit, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Output Unit") {
                    Picker("Unit", selection: $outputUnit) {
                        ForEach(conversionUnit, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Output Temperature") {
                    Text(convertTemperature, format: .number)
                }
            }
            .navigationTitle("Unit Conversion")
            .toolbar {
                if isTemperatureFocus {
                    Button("Done") {
                        isTemperatureFocus = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
