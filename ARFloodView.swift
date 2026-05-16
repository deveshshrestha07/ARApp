import SwiftUI
import RealityKit
import ARKit
import UIKit

struct ARFloodView: View {
    @State private var showSafeMessage = false
    @State private var distanceRemaining = 450
    @State private var pulse = false

    var body: some View {
        ZStack(alignment: .top) {
            ARArrowRouteView()
                .ignoresSafeArea()

            Circle()
                .fill(Color.red.opacity(0.25))
                .frame(width: pulse ? 240 : 170, height: pulse ? 240 : 170)
                .position(x: 90, y: 390)
                .animation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true), value: pulse)

            VStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Image(systemName: "figure.walk")
                            .font(.title)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.green)
                            .clipShape(Circle())

                        VStack(alignment: .leading) {
                            Text("Head to the Safe Zone")
                                .font(.title2)
                                .bold()
                                .foregroundColor(.white)

                            Text(routeInstruction)
                                .foregroundColor(.white.opacity(0.85))
                        }

                        Spacer()
                    }

                    HStack {
                        Label("\(distanceRemaining)m", systemImage: "mappin.circle.fill")
                        Text("•")
                        Text("5 min")
                    }
                    .foregroundColor(.green)
                    .bold()
                }
                .padding()
                .background(Color.black.opacity(0.72))
                .cornerRadius(24)
                .padding(.horizontal)
                .padding(.top, 55)

                Spacer()

                VStack(spacing: 8) {
                    Text("Evacuation Progress")
                        .font(.headline)
                        .foregroundColor(.white)

                    ProgressView(value: Double(450 - distanceRemaining), total: 450)
                        .tint(.green)

                    Text("\(distanceRemaining)m remaining to shelter")
                        .foregroundColor(.white)
                }
                .padding()
                .background(Color.black.opacity(0.65))
                .cornerRadius(20)
                .padding(.horizontal)

                if showSafeMessage {
                    Text("SAFE ZONE REACHED")
                        .font(.title)
                        .bold()
                        .foregroundColor(.green)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                }

                Button("Simulate Movement") {
                    if distanceRemaining > 0 {
                        distanceRemaining -= 90
                    }

                    if distanceRemaining <= 0 {
                        distanceRemaining = 0
                        showSafeMessage = true
                    }
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(18)
                .padding(.bottom, 30)
            }
        }
        .onAppear {
            pulse = true
        }
    }

    var routeInstruction: String {
        if distanceRemaining > 330 {
            return "Continue straight"
        } else if distanceRemaining > 240 {
            return "Turn left soon"
        } else if distanceRemaining > 120 {
            return "Continue, then turn right"
        } else if distanceRemaining > 0 {
            return "Proceed to shelter"
        } else {
            return "You are in a safe zone"
        }
    }
}

struct ARArrowRouteView: UIViewRepresentable {
    func makeUIView(context: Context) -> ARView {
        let arView = ARView(frame: .zero)

        let config = ARWorldTrackingConfiguration()
        config.planeDetection = [.horizontal]
        config.environmentTexturing = .automatic
        arView.session.run(config)

        let anchor = AnchorEntity(world: [0, -0.35, -0.9])

        addArrowRoute(to: anchor)
        addFloodRiskZone(to: anchor)
        addShelterMarker(to: anchor)

        arView.scene.addAnchor(anchor)
        return arView
    }

    func updateUIView(_ uiView: ARView, context: Context) {}

    private func addArrowRoute(to anchor: AnchorEntity) {

        // 1. Straight route
        for i in 0..<5 {
            let arrow = makeArrow(color: UIColor.systemGreen)

            arrow.position = [
                0,
                0.02,
                Float(-i) * 0.42
            ]

            anchor.addChild(arrow)
        }

        // 2. Left turn route
        for i in 0..<4 {
            let arrow = makeArrow(color: UIColor.systemGreen)

            arrow.position = [
                Float(-i) * 0.35,
                0.02,
                -2.0
            ]

            arrow.orientation = simd_quatf(
                angle: -.pi / 2,
                axis: [0, 1, 0]
            )

            anchor.addChild(arrow)
        }

        // 3. Continue straight after left turn
        for i in 0..<5 {
            let arrow = makeArrow(color: UIColor.systemGreen)

            arrow.position = [
                -1.2,
                0.02,
                -2.0 - Float(i) * 0.42
            ]

            anchor.addChild(arrow)
        }

        // 4. Right turn route
        for i in 0..<4 {
            let arrow = makeArrow(color: UIColor.systemGreen)

            arrow.position = [
                -1.2 + Float(i) * 0.35,
                0.02,
                -4.2
            ]

            arrow.orientation = simd_quatf(
                angle: .pi / 2,
                axis: [0, 1, 0]
            )

            anchor.addChild(arrow)
        }

        // 5. Final straight path to shelter
        for i in 0..<6 {
            let arrow = makeArrow(color: UIColor.systemGreen)

            arrow.position = [
                0,
                0.02,
                -4.2 - Float(i) * 0.42
            ]

            anchor.addChild(arrow)
        }
    }

    private func makeArrow(color: UIColor) -> Entity {
        let arrowRoot = Entity()

        let material = SimpleMaterial(
            color: color.withAlphaComponent(0.92),
            isMetallic: false
        )

        let head = ModelEntity(
            mesh: .generateBox(size: [0.48, 0.045, 0.32]),
            materials: [material]
        )
        head.position = [0, 0, -0.12]
        head.orientation = simd_quatf(angle: .pi / 4, axis: [0, 1, 0])
        arrowRoot.addChild(head)

        let head2 = ModelEntity(
            mesh: .generateBox(size: [0.48, 0.045, 0.32]),
            materials: [material]
        )
        head2.position = [0, 0, -0.12]
        head2.orientation = simd_quatf(angle: -.pi / 4, axis: [0, 1, 0])
        arrowRoot.addChild(head2)

        let tail = ModelEntity(
            mesh: .generateBox(size: [0.18, 0.04, 0.45]),
            materials: [material]
        )
        tail.position = [0, 0, 0.20]
        arrowRoot.addChild(tail)

        return arrowRoot
    }

    private func addFloodRiskZone(to anchor: AnchorEntity) {
        let redMaterial = SimpleMaterial(
            color: UIColor.red.withAlphaComponent(0.65),
            isMetallic: false
        )

        let floodZone = ModelEntity(
            mesh: .generateBox(size: [0.85, 0.025, 0.85]),
            materials: [redMaterial]
        )

        floodZone.position = [-0.75, 0.01, -1.15]
        anchor.addChild(floodZone)
    }

    private func addShelterMarker(to anchor: AnchorEntity) {
        let blueMaterial = SimpleMaterial(
            color: UIColor.systemBlue,
            isMetallic: false
        )

        let shelter = ModelEntity(
            mesh: .generateBox(size: [0.38, 0.38, 0.38]),
            materials: [blueMaterial]
        )

        shelter.position = [0, 0.35, -6.7]
        anchor.addChild(shelter)

        let beaconMaterial = SimpleMaterial(
            color: UIColor.cyan.withAlphaComponent(0.85),
            isMetallic: false
        )

        let beacon = ModelEntity(
            mesh: .generateSphere(radius: 0.22),
            materials: [beaconMaterial]
        )

        beacon.position = [0, 0.85, -6.7]
        anchor.addChild(beacon)
    }
}
