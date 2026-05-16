import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }

            RiskMapView()
                .tabItem { Label("Map", systemImage: "map.fill") }

            ARFloodView()
                .tabItem { Label("AR", systemImage: "arkit") }

            ChecklistView()
                .tabItem { Label("Checklist", systemImage: "checkmark.circle.fill") }

            SurveyView()
                .tabItem { Label("Survey", systemImage: "checklist") }
        }
    }
}
