import SwiftUI

struct CPUApp: View {
    @State private var selectedTab: Tab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                DashboardView()
                    .preferredColorScheme(.light)
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }
            .tag(Tab.home)

            NavigationStack {
                PlaceholderView(title: "News")
                    .navigationTitle("News")
            }
            .tabItem {
                Label("News", systemImage: "newspaper")
            }
            .tag(Tab.news)

            NavigationStack {
                PlaceholderView(title: "Security")
                    .navigationTitle("Security")
            }
            .tabItem {
                Label("Security", systemImage: "lock.shield")
            }
            .tag(Tab.security)

            NavigationStack {
                PlaceholderView(title: "Settings")
                    .navigationTitle("Settings")
            }
            .tabItem {
                Label("Settings", systemImage: "gear")
            }
            .tag(Tab.settings)
        }
        .tint(Color(Color.accentColor))
    }
}

extension Color{
     static let accentColor = Color(.blue)
}

enum Tab: String, CaseIterable, Identifiable {
    case home, news, security, settings
    var id: String { rawValue }
}

struct DashboardView: View {
    let cards: [(title: String, subtitle: String, icon: String)] = [
        ("Grades", "View your grades", "graduationcap"),
        ("Schedules", "View your schedules", "calendar"),
        ("Accounts", "View student records", "person.crop.circle"),
        ("Emergency", "View contacts", "exclamationmark.triangle")
    ]
    let services: [(name: String, icon: String)] = [
        ("My CPU", "cpu"),
        ("LMS", "book.closed"),
        ("College", "building.2"),
        ("Calendar", "calendar"),
        ("Library", "books.vertical"),
        ("Events", "sparkles"),
        ("News", "newspaper"),
        ("Settings", "gear"),
    ]
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                // Cards Grid
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    ForEach(cards, id: \.title) { card in
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: card.icon)
                                    .font(.title2)
                                    .foregroundColor(Color.accentColor)
                                Spacer()
                            }
                            Text(card.title)
                                .font(.headline)
                            Text(card.subtitle)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .frame(height: 120)
                        .background(Color(.systemGray6))
                        .cornerRadius(18)
                    }
                }
                .padding(.horizontal)

                // Services
                Text("Services")
                    .font(.headline)
                    .padding(.horizontal)
                    .padding(.top, 10)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 18) {
                    ForEach(services, id: \.name) { service in
                        VStack(spacing: 8) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 14).fill(Color(.systemGray6))
                                    .frame(width: 64, height: 64)
                                Image(systemName: service.icon)
                                    .font(.title)
                                    .foregroundColor(Color.accentColor)
                            }
                            Text(service.name)
                                .font(.caption)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 80) // space for tab bar
            }
            .padding(.top)
        }
        .navigationTitle("Welcome")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Image(systemName: "person.crop.circle")
                    .resizable()
                    .frame(width: 28, height: 28)
                    .foregroundStyle(Color.accentColor)
            }
        }
        .background(Color(.systemBackground))
        .ignoresSafeArea(.all, edges: .bottom)
    }
}

struct PlaceholderView: View {
    let title: String
    var body: some View {
        ZStack {
            Color(.systemBackground).ignoresSafeArea()
            Text(title)
                .font(.largeTitle)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    CPUApp()
}
