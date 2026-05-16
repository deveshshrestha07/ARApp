import SwiftUI
import MapKit

struct RiskMapView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: -37.8136, longitude: 144.9631),
        span: MKCoordinateSpan(latitudeDelta: 0.025, longitudeDelta: 0.025)
    )

    let locations = [
        MapLocation(name: "Start", coordinate: CLLocationCoordinate2D(latitude: -37.8136, longitude: 144.9631), icon: "location.fill", color: .blue),
        MapLocation(name: "Flood Risk", coordinate: CLLocationCoordinate2D(latitude: -37.8150, longitude: 144.9660), icon: "exclamationmark.triangle.fill", color: .red),
        MapLocation(name: "Safe Shelter", coordinate: CLLocationCoordinate2D(latitude: -37.8100, longitude: 144.9700), icon: "house.fill", color: .green)
    ]

    var body: some View {
        ZStack(alignment: .top) {
            Map(coordinateRegion: $region, annotationItems: locations) { item in
                MapAnnotation(coordinate: item.coordinate) {
                    VStack {
                        Image(systemName: item.icon)
                            .font(.title2)
                            .foregroundColor(item.color)
                            .padding(10)
                            .background(Color.white)
                            .clipShape(Circle())
                            .shadow(radius: 4)

                        Text(item.name)
                            .font(.caption)
                            .bold()
                            .padding(6)
                            .background(Color.white)
                            .cornerRadius(8)
                    }
                }
            }
            .ignoresSafeArea()

            VStack(spacing: 10) {
                Text("Flood Risk Map")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.white)

                Text("Blue = Start • Red = Flood Risk • Green = Shelter")
                    .font(.caption)
                    .foregroundColor(.white)
                    .padding(10)
                    .background(Color.black.opacity(0.7))
                    .cornerRadius(12)
            }
            .padding(.top, 55)

            VStack {
                Spacer()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Nearest Safe Shelter").font(.headline).bold()
                    Text("City Community Centre").bold()
                    Text("Capacity: 240 people")
                    Text("Food, water, and emergency support available")
                        .font(.caption)
                        .foregroundColor(.gray)

                    Divider()

                    Text("Route: Start → avoid flood-risk zone → City Community Centre")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(22)
                .shadow(radius: 5)
                .padding()
            }
        }
    }
}

struct MapLocation: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let icon: String
    let color: Color
}
