//
//  TextBootcamp.swift
//  Bootcamp
//
//  Created by Matthew Sto. Tomas on 2/3/26.
//

import SwiftUI

struct TextBootcamp: View {
    var body: some View {
        TabView {
            VStack{
                Text("Tab")
            }
            .tabItem {
                Label("Tab", systemImage: "house")
            }
        }
    }
}

#Preview {
    TextBootcamp()
}
