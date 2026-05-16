import SwiftUI

struct SurveyView: View {
    @State private var usefulness = 3.0
    @State private var clarity = 3.0
    @State private var preparedness = 3.0
    @State private var comments = ""
    @State private var submitted = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("User Evaluation Survey")
                    .font(.largeTitle)
                    .bold()

                Text("This survey evaluates whether the prototype improves flood-risk understanding and evacuation preparedness.")
                    .foregroundColor(.gray)

                surveySlider(title: "AR route guidance was useful", value: $usefulness)
                surveySlider(title: "Flood-risk information was clear", value: $clarity)
                surveySlider(title: "Prototype improved preparedness", value: $preparedness)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Comments").bold()

                    TextEditor(text: $comments)
                        .frame(height: 150)
                        .padding(8)
                        .background(Color(.systemGray6))
                        .cornerRadius(16)
                }

                Button {
                    submitted = true
                } label: {
                    Text("Submit Evaluation")
                        .bold()
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(18)
                }

                if submitted {
                    Text("Evaluation submitted successfully.")
                        .bold()
                        .foregroundColor(.green)
                }
            }
            .padding()
        }
    }

    func surveySlider(title: String, value: Binding<Double>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).bold()
            Slider(value: value, in: 1...5, step: 1)
            Text("Rating: \(Int(value.wrappedValue))/5").foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(18)
    }
}
