//
//  DatePickerView.swift
//  BetterRest
//
//  Created by Ben Do on 11/28/25.
//

import SwiftUI

struct DatePickerView: View {
    @State private var wakeUp = Date.now
    var dateComponents = Calendar.current.dateComponents([.hour, .minute], from: Date.now)
    
    var body: some View {
        VStack {
            DatePicker("Please enter a date", selection: $wakeUp)
                .labelsHidden()
            DatePicker("Please enter a time", selection: $wakeUp, displayedComponents: .hourAndMinute)
            
            // One-sided range
            DatePicker("Please enter a date range", selection: $wakeUp, in: Date.now...)
            Text(wakeUp, format: .dateTime.hour().minute())
            Text(wakeUp, format: .dateTime.month().day().year())
            Text(wakeUp.formatted(date: .long, time: .shortened))
                
        }
    }
    
    func exampleDates() {
        // Create a second date that adds time interval from now to tomorrow in seconds
        let tomorrow = Date.now.addingTimeInterval(86400)
        
        // Create a range from today to tomorrow
        let range = Date.now...tomorrow
    }
}

#Preview {
    DatePickerView()
}
