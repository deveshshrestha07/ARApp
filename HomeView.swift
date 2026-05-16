import SwiftUI

struct HomeView: View {
    @State private var pulse = false
    @State private var showEmergencyPopup = false
    @State private var callErrorMessage = ""

    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    colors: [Color.blue.opacity(0.95), Color.black],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        Image(systemName: "water.waves")
                            .font(.system(size: 85))
                            .foregroundColor(.white)
                            .scaleEffect(pulse ? 1.08 : 0.95)
                            .animation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true), value: pulse)
                            .padding(.top, 40)

                        Text("RainGuard AR")
                            .font(.system(size: 42, weight: .bold))
                            .foregroundColor(.white)

                        Text("Flood Evacuation & Disaster Risk Visualisation")
                            .font(.headline)
                            .foregroundColor(.white.opacity(0.85))
                            .multilineTextAlignment(.center)

                        alertCard
                        weatherCard
                        sosCard

                        HStack(spacing: 14) {
                            NavigationLink(destination: RiskMapView()) {
                                featureCard(title: "Risk Map", icon: "map.fill", detail: "Flood zones")
                            }
                            .buttonStyle(.plain)

                            NavigationLink(destination: ARFloodView()) {
                                featureCard(title: "AR Route", icon: "arkit", detail: "Safe guidance")
                            }
                            .buttonStyle(.plain)
                        }

                        researchCard
                        severityCard
                        safetyTips
                    }
                    .padding()
                }
            }
            .onAppear { pulse = true }
            .alert("Emergency Call", isPresented: $showEmergencyPopup) {
                Button("Cancel", role: .cancel) { }
                Button("Open Phone App") {
                    callEmergency()
                }
            } message: {
                Text("This will open the Phone app with 000 for emergency assistance.")
            }
        }
    }

    var sosCard: some View {
        card {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Image(systemName: "phone.fill").foregroundColor(.white).font(.title)
                    Text("Emergency Assistance").font(.title3).bold().foregroundColor(.white)
                    Spacer()
                }

                Text("Quick emergency access during flood evacuation.")
                    .foregroundColor(.white.opacity(0.85))

                Button(action: {
                    showEmergencyPopup = true
                }) {
                    Text("Call Emergency Services")
                        .bold()
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(18)
                }

                if !callErrorMessage.isEmpty {
                    Text(callErrorMessage)
                        .font(.caption)
                        .foregroundColor(.yellow)
                }
            }
        }
    }

    func callEmergency() {
        if let telPrompt = URL(string: "telprompt://000"),
           UIApplication.shared.canOpenURL(telPrompt) {
            UIApplication.shared.open(telPrompt)
            return
        }

        if let tel = URL(string: "tel://000"),
           UIApplication.shared.canOpenURL(tel) {
            UIApplication.shared.open(tel)
            return
        }

        callErrorMessage = "Phone calling is not available on this device. Please dial 000 manually."
    }

    var alertCard: some View {
        card {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Circle().fill(Color.orange).frame(width: 16, height: 16)
                    Text("Moderate Flood Risk").font(.title2).bold().foregroundColor(.white)
                    Spacer()
                    Image(systemName: "exclamationmark.triangle.fill").foregroundColor(.orange).font(.title2)
                }

                Text("Safe evacuation routes are available. Avoid marked flood-risk areas and proceed to the nearest shelter.")
                    .foregroundColor(.white.opacity(0.9))

                Text("Nearest shelter: City Community Centre • 450m")
                    .font(.subheadline)
                    .bold()
                    .foregroundColor(.green)
            }
        }
    }

    var weatherCard: some View {
        card {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    VStack(alignment: .leading) {
                        Text("Current Weather").font(.title3).bold().foregroundColor(.white)
                        Text("Melbourne, VIC").foregroundColor(.white.opacity(0.8))
                    }
                    Spacer()
                    Image(systemName: "cloud.rain.fill")
                        .font(.system(size: 42))
                        .foregroundColor(.cyan)
                }

                HStack {
                    weatherItem("Temp", "18°C")
                    Spacer()
                    weatherItem("Rain", "72%")
                    Spacer()
                    weatherItem("Wind", "22 km/h")
                }

                HStack {
                    Circle().fill(Color.orange).frame(width: 12, height: 12)
                    Text("Moderate flood warning active")
                        .foregroundColor(.orange)
                        .bold()
                }
            }
        }
    }

    var researchCard: some View {
        card {
            VStack(alignment: .leading, spacing: 10) {
                Text("Research Prototype").font(.title3).bold().foregroundColor(.white)
                Text("This prototype demonstrates how AR can support flood evacuation preparedness, route understanding, and disaster risk communication.")
                    .foregroundColor(.white.opacity(0.85))
            }
        }
    }

    var severityCard: some View {
        card {
            VStack(alignment: .leading, spacing: 12) {
                Text("Flood Severity Levels").font(.title3).bold().foregroundColor(.white)
                severityRow(color: .green, title: "Low", detail: "Minor water accumulation")
                severityRow(color: .orange, title: "Moderate", detail: "Road flooding possible")
                severityRow(color: .red, title: "Severe", detail: "Evacuation recommended")
            }
        }
    }

    var safetyTips: some View {
        card {
            VStack(alignment: .leading, spacing: 10) {
                Text("Safety Tips").font(.title3).bold().foregroundColor(.white)
                Text("• Avoid flooded roads\n• Follow safe route guidance\n• Move toward marked shelter\n• Do not cross red flood-risk zones")
                    .foregroundColor(.white.opacity(0.85))
            }
        }
    }

    func featureCard(title: String, icon: String, detail: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: icon).font(.system(size: 36)).foregroundColor(.green)
            Text(title).bold().foregroundColor(.white)
            Text(detail).font(.caption).foregroundColor(.white.opacity(0.75))
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.white.opacity(0.13))
        .cornerRadius(24)
    }

    func weatherItem(_ title: String, _ value: String) -> some View {
        VStack {
            Text(title).font(.caption).foregroundColor(.white.opacity(0.7))
            Text(value).bold().foregroundColor(.white)
        }
    }

    func severityRow(color: Color, title: String, detail: String) -> some View {
        HStack {
            Circle().fill(color).frame(width: 14, height: 14)
            VStack(alignment: .leading) {
                Text(title).bold().foregroundColor(.white)
                Text(detail).font(.caption).foregroundColor(.white.opacity(0.8))
            }
            Spacer()
        }
    }

    func card<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white.opacity(0.14))
            .cornerRadius(24)
    }
}
