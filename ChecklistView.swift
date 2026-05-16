//
//  ChecklistView.swift
//  AR App
//
//  Created by Mac on 14/05/2026.
//

import SwiftUI

struct ChecklistView: View {
    @State private var kit = false
    @State private var route = false
    @State private var family = false
    @State private var documents = false

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Emergency Preparedness")
                    .font(.largeTitle)
                    .bold()

                Toggle("Emergency kit packed", isOn: $kit)
                Toggle("Safe route reviewed", isOn: $route)
                Toggle("Family notified", isOn: $family)
                Toggle("Important documents secured", isOn: $documents)

                Text("Preparedness Score: \(score)/4")
                    .font(.title2)
                    .bold()
                    .foregroundColor(score >= 3 ? .green : .orange)

                ProgressView(value: Double(score), total: 4)
                    .tint(score >= 3 ? .green : .orange)

                Spacer()
            }
            .padding()
        }
    }

    var score: Int {
        [kit, route, family, documents].filter { $0 }.count
    }
}
