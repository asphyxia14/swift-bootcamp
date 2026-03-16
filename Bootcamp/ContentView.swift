//
//  ContentView.swift
//  Bootcamp
//
//  Created by Matthew Sto. Tomas on 2/3/26.
//

import SwiftUI

struct taskEntry: View {
    var taskName: LocalizedStringKey
    @State var isOn: Bool = true
    
    var body: some View {
        Toggle(taskName, isOn: $isOn)
        
    }
}

struct taskView: View {
    var body: some View {
        List {
            taskEntry(taskName: "hello world")
        }
    }
}

struct CalendarDatePickerView: View {
    @State private var selectedDate = Date()

    var body: some View {
        VStack {
            DatePicker("Select Date", selection: $selectedDate, displayedComponents: [.date])
                // Use GraphicalDatePickerStyle for an inline calendar view
                .datePickerStyle(GraphicalDatePickerStyle())
                .padding()
            
            Text("Selected date is: \(selectedDate.formatted(date: .long, time: .omitted))")
        }
    }
}

struct calendarView: View {
    @State private var isChecked: Bool = false
    var body: some View {
        List {
            CalendarDatePickerView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            // Task page
            NavigationStack {
                taskView()
                    .navigationTitle("Header")
            }
            .tabItem {
                Label("Tasks", systemImage: "list.bullet")
            }
            
            // Calendar page
            NavigationStack {
                calendarView()
                    .navigationTitle(Text("Calendar"))
            }
            .tabItem {
                Label("Calendar", systemImage: "calendar")
            }
            
        }
    }
}

#Preview {
    ContentView()
}
