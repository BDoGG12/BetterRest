//
//  StepperView.swift
//  BetterRest
//
//  Created by Ben Do on 11/28/25.
//

import SwiftUI

struct StepperView: View {
    @State private var sleepAmount: Double = 8.0
    var body: some View {
        Stepper("\(sleepAmount.formatted()) hours", value: $sleepAmount, in: 4...12, step: 0.25)
    }
}

#Preview {
    StepperView()
}
