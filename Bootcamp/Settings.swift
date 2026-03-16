//
//  Settings.swift
//  Bootcamp
//
//  Created by Matthew Sto. Tomas on 2/4/26.
//

import SwiftUI

struct Settings: View {
    var body: some View {
        NavigationStack {
                    itemList()
                        .navigationTitle("Settings")
            
                }
        
    }
}

struct itemList: View {
    @State var isOn: Bool = true

    var body: some View {
        TabView {
            List {
                        Section {
                            Toggle("Airplane Mode", systemImage: "airplane", isOn: $isOn)
                                        Label("Wi-Fi", systemImage: "wifi")
                                        Label("Bluetooth", systemImage: "b.circle")
                                        Label("Cellular", systemImage: "cellularbars")
                                        Label("Personal Hotspot", systemImage: "personalhotspot")
                                        Label("Battery", systemImage: "battery.100percent")
                        }
                        
                        }
            .tabItem {
                Label("Settings", systemImage: "gearshape")
                
                    }
            List {
                Section {
                    
                    }
                
                }
            .tabItem {
                Label("More", systemImage: "ellipsis")
            }
            List{
                
            }
            .tabItem {
                Label("Help", systemImage: "questionmark")
            }
        }
        
    }
}

#Preview {
    Settings()
}
