import SwiftUI
import AudioToolbox

let appVersion = "1.0.0"

struct ContentView: View {
    @State private var isRepeating = false
    @State private var repeatTimer: Timer?

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 28) {

                    // MARK: - Impact
                    SectionHeader("Impact")
                    HStack(spacing: 12) {
                        VibButton("Light") {
                            UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        }
                        VibButton("Medium") {
                            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                        }
                        VibButton("Heavy") {
                            UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
                        }
                    }

                    // MARK: - Notification
                    SectionHeader("Notification")
                    HStack(spacing: 12) {
                        VibButton("Success", color: .green) {
                            UINotificationFeedbackGenerator().notificationOccurred(.success)
                        }
                        VibButton("Warning", color: .orange) {
                            UINotificationFeedbackGenerator().notificationOccurred(.warning)
                        }
                        VibButton("Error", color: .red) {
                            UINotificationFeedbackGenerator().notificationOccurred(.error)
                        }
                    }

                    // MARK: - Other
                    SectionHeader("Other")
                    VibButton("Selection", color: .purple) {
                        UISelectionFeedbackGenerator().selectionChanged()
                    }

                    // MARK: - Buzz (full vibration)
                    SectionHeader("Buzz")
                    Button(action: {
                        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                    }) {
                        Text("Buzz")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.black)
                            .foregroundColor(.white)
                            .cornerRadius(14)
                    }

                    // MARK: - Repeat toggle
                    SectionHeader("Repeat")
                    Toggle(isOn: $isRepeating) {
                        Text(isRepeating ? "Repeating…" : "Repeat Buzz")
                            .fontWeight(.semibold)
                    }
                    .tint(.indigo)
                    .padding(.horizontal, 4)
                    .onChange(of: isRepeating) { on in
                        if on {
                            repeatTimer = Timer.scheduledTimer(withTimeInterval: 0.8, repeats: true) { _ in
                                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                            }
                        } else {
                            repeatTimer?.invalidate()
                            repeatTimer = nil
                        }
                    }

                    Spacer(minLength: 20)
                    Text("v\(appVersion)")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
                .padding()
            }
            .navigationTitle("Vibrate")
        }
    }
}

// MARK: - Helpers

struct SectionHeader: View {
    let title: String
    init(_ title: String) { self.title = title }
    var body: some View {
        HStack {
            Text(title)
                .font(.headline)
                .foregroundColor(.secondary)
            Spacer()
        }
    }
}

struct VibButton: View {
    let title: String
    let color: Color
    let action: () -> Void

    init(_ title: String, color: Color = .blue, action: @escaping () -> Void) {
        self.title = title
        self.color = color
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(color)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }
}

#Preview {
    ContentView()
}
